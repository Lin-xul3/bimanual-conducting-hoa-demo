/*
 * gesture_mapping.js  -  bimanual mapping layer
 * Bimanual Conducting -> Higher-Order Ambisonics demo (Linsen Xu)
 *
 * Input  (OSC via [udpreceive 8000], or messages from the patch UI)
 *   /conductor/right/acc   ax ay az     baton hand, linear acceleration (m/s^2, gravity removed)
 *   /conductor/right/gyro  gx gy gz     baton hand, angular rate (deg/s)            [received, reserved]
 *   /conductor/left/euler  yaw pitch roll   free hand orientation (degrees)
 *   /conductor/torso/euler yaw pitch roll   torso orientation (degrees)
 *   /conductor/cue         reset | end
 *   tap                    manual beat (space bar), uses manual_energy
 *   drag  az el            manual direction from the circular view
 *   manual_spread / manual_reverb / manual_energy  value
 *   calibrate              current free-hand yaw becomes "front", current torso pitch becomes neutral
 *
 * Mapping (the bimanual split of the research proposal)
 *   RIGHT hand (baton) = time and energy
 *       ictus (beat) detection  -> advances the score, triggers the articulation envelope
 *       peak acceleration       -> beat energy -> dynamics (accent level)
 *       running RMS of motion   -> brightness (low-pass cutoff of the ensemble)
 *   LEFT hand + TORSO = space
 *       left-hand yaw / pitch   -> azimuth / elevation of the ensemble
 *       left-hand roll (palm opening) -> spread (width of the ensemble, 15..360 deg)
 *       torso lean (pitch)      -> reverberant (diffuse) energy
 *
 * Outlets
 *   0 -> chorale_score.js   beat <energy 0..1> <bpm>, reset
 *   1 -> encoder gen~       azim, elev, spread, reverb
 *   2 -> ensemble gen~      bright
 *   3 -> conductor_view (jsui)
 */

inlets = 1;
outlets = 4;

var OUT_SCORE = 0, OUT_ENC = 1, OUT_ENS = 2, OUT_VIEW = 3;

// ---------------- tunable constants ----------------
var MIN_THRESH = 4.0;     // m/s^2: smallest acceleration peak that can count as an ictus
var MAX_PEAK = 30.0;      // m/s^2: peak that maps to full energy
var ROLL_NARROW = 10.0;   // deg of palm roll for the narrowest image
var ROLL_WIDE = 150.0;    // deg of palm roll for full envelopment
var SPREAD_MIN = 15.0, SPREAD_MAX = 360.0;
var LEAN_FWD = -10.0, LEAN_BACK = 15.0;   // torso pitch range (deg)
var REVERB_MIN = 0.05, REVERB_MAX = 0.7;

// ---------------- state ----------------
var yawOffset = 0, torsoOffset = 0;
var lastLeftYaw = 0, lastTorsoPitch = 0;
var az = 0, el = 0, spread = 30, reverb = 0.2;
var manualEnergy = 0.6;

var SMOOTH = 0.55;             // one-pole low-pass on |a| before the peak test (~13 Hz at 100 Hz input)
var mFilt = 0;                 // smoothed |a|
var p1 = 0, p2 = 0;            // previous two smoothed magnitudes (local-max test)
var r1 = 0, r2 = 0;            // previous two raw magnitudes (the beat's energy is read from the raw peak)
var lastBeat = 0;              // ms
var avgPeak = 12.0;            // running mean of detected peaks (adaptive threshold)
var bpm = 0;
var energy = 0;
var rms = 0;                   // running mean square of acceleration magnitude
var accCount = 0;
var viewThrottle = 0;
var viewDirty = true;          // the display gets the latest space parameters at ~30 Hz, not at sensor rate

var rateTask = new Task(reportRate, this);
rateTask.interval = 1000;
rateTask.repeat();

var viewTask = new Task(flushView, this);
viewTask.interval = 33;
viewTask.repeat();

function now() { return new Date().getTime(); }
function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }
function lin(v, a, b, c, d) { return c + (d - c) * (v - a) / (b - a); }
function wrap180(a) { a = (a + 180) % 360; if (a < 0) a += 360; return a - 180; }

// ---------------- OSC dispatch ----------------
function anything() {
    var a = arrayfromargs(arguments);
    switch (messagename) {
        case "/conductor/right/acc":   rightAcc(a[0], a[1], a[2]); break;
        case "/conductor/right/gyro":  break; // reserved for articulation features (v2)
        case "/conductor/left/euler":  leftEuler(a[0], a[1], a[2]); break;
        case "/conductor/torso/euler": torsoEuler(a[0], a[1], a[2]); break;
        case "/conductor/cue":         cue(a[0]); break;
        default: post("gesture_mapping: unknown message " + messagename + "\n");
    }
}

// ---------------- right hand: time and energy ----------------
function rightAcc(x, y, z) {
    accCount++;
    var m = Math.sqrt(x * x + y * y + z * z);
    var t = now();

    rms += 0.05 * (m * m - rms);
    mFilt += SMOOTH * (m - mFilt);

    // forget loud passages slowly when no beat arrives, so soft beats are found again
    var ioi = bpm > 0 ? 60000 / bpm : 800;
    if (t - lastBeat > 1.5 * ioi) avgPeak = Math.max(MIN_THRESH, avgPeak * 0.995);

    // ictus = local maximum of the smoothed |a| above an adaptive threshold, outside the refractory window
    var thresh = Math.max(MIN_THRESH, 0.45 * avgPeak);
    var refractory = clamp(0.5 * ioi, 180, 600);
    if (p1 > p2 && p1 >= mFilt && p1 > thresh && (t - lastBeat) > refractory) {
        fireBeat(Math.max(m, r1, r2), t);      // energy from the raw peak, so smoothing keeps the calibration
    }
    p2 = p1;
    p1 = mFilt;
    r2 = r1;
    r1 = m;

    // continuous intensity -> brightness
    var intensity = clamp(Math.sqrt(rms) / 12.0, 0, 1);
    var bright = clamp(0.12 + 0.5 * energy + 0.38 * intensity, 0, 1);
    outlet(OUT_ENS, "bright", bright);
    if (++viewThrottle % 4 == 0) outlet(OUT_VIEW, "intensity", intensity);
}

function fireBeat(peak, t) {
    var ioi = t - lastBeat;
    if (ioi > 250 && ioi < 2000) {
        var inst = 60000 / ioi;
        bpm = bpm > 0 ? 0.6 * bpm + 0.4 * inst : inst;
    } else if (ioi >= 2000) {
        bpm = 0;   // a new start: tempo unknown until the next beat
    }
    lastBeat = t;
    avgPeak = 0.75 * avgPeak + 0.25 * peak;
    energy = clamp((peak - MIN_THRESH) / (MAX_PEAK - MIN_THRESH), 0, 1);
    sendBeat(energy);
}

function sendBeat(e) {
    outlet(OUT_SCORE, "beat", e, bpm);
    outlet(OUT_VIEW, "beat", e);
    outlet(OUT_VIEW, "bpm", bpm);
}

// ---------------- left hand + torso: space ----------------
function leftEuler(yaw, pitch, roll) {
    lastLeftYaw = yaw;
    az = wrap180(yaw - yawOffset);
    el = clamp(pitch, -20, 75);
    spread = clamp(lin(Math.abs(roll), ROLL_NARROW, ROLL_WIDE, SPREAD_MIN, SPREAD_MAX), SPREAD_MIN, SPREAD_MAX);
    sendDirection();
}

function torsoEuler(yaw, pitch, roll) {
    lastTorsoPitch = pitch;
    reverb = clamp(lin(pitch - torsoOffset, LEAN_FWD, LEAN_BACK, REVERB_MIN, REVERB_MAX), 0, 0.8);
    sendReverb();
}

// each stream sends only what it changes; the display is refreshed by viewTask
function sendDirection() {
    outlet(OUT_ENC, "azim", az);
    outlet(OUT_ENC, "elev", el);
    outlet(OUT_ENC, "spread", spread);
    viewDirty = true;
}

function sendReverb() {
    outlet(OUT_ENC, "reverb", reverb);
    viewDirty = true;
}

function flushView() {
    if (!viewDirty) return;
    viewDirty = false;
    outlet(OUT_VIEW, "center", az, el, spread, reverb);
}

// ---------------- cues and manual control ----------------
function cue(what) {
    if (what == "reset") {
        bpm = 0; energy = 0; lastBeat = 0; avgPeak = 12.0;
        mFilt = 0; p1 = 0; p2 = 0; r1 = 0; r2 = 0; rms = 0;
        outlet(OUT_SCORE, "reset");
    }
}

function tap() {
    var t = now();
    var ioi = t - lastBeat;
    if (ioi > 250 && ioi < 2000) bpm = bpm > 0 ? 0.6 * bpm + 0.4 * (60000 / ioi) : 60000 / ioi;
    else if (ioi >= 2000) bpm = 0;
    lastBeat = t;
    energy = manualEnergy;
    outlet(OUT_ENS, "bright", clamp(0.15 + 0.7 * energy, 0, 1));
    sendBeat(energy);
}

function drag(a, e) { az = wrap180(a); el = clamp(e, -20, 75); sendDirection(); }
function manual_spread(v) { spread = clamp(v, SPREAD_MIN, SPREAD_MAX); sendDirection(); }
function manual_reverb(v) { reverb = clamp(v, 0, 0.8); sendReverb(); }
function manual_energy(v) { manualEnergy = clamp(v, 0, 1); }

function calibrate() {
    yawOffset = lastLeftYaw;
    torsoOffset = lastTorsoPitch;
    post("gesture_mapping: calibrated (front yaw " + yawOffset.toFixed(1) + ", torso pitch " + torsoOffset.toFixed(1) + ")\n");
}

function reportRate() {
    outlet(OUT_VIEW, "rate", accCount);
    accCount = 0;
}

function loadbang() { sendDirection(); sendReverb(); }
