/*
 * simulator.js  -  scripted 60-second conducting performance, sent as OSC over UDP
 *
 * Stands in for the wearable IMUs (baton hand, free hand, torso) until the ESP32 hardware is built.
 * It sends exactly the messages the hardware will send, so the Max patch cannot tell the difference.
 *
 *   /conductor/right/acc   ax ay az      (m/s^2, gravity removed)  100 Hz
 *   /conductor/right/gyro  gx gy gz      (deg/s)                   100 Hz
 *   /conductor/left/euler  yaw pitch roll (deg)                    100 Hz
 *   /conductor/torso/euler yaw pitch roll (deg)                    100 Hz
 *   /conductor/cue         reset | end
 *
 * In Max:      [node.script simulator.js @autostart 1]  then send "play" / "stop" / "port 8000"
 * In terminal: node simulator.js --port 8000 [--host 127.0.0.1]
 */

const dgram = require("dgram");

let maxApi = null;
try { maxApi = require("max-api"); } catch (e) { maxApi = null; }

const FRAME_RATE = 100;
const PREP_TIME = 3.0;      // s of stillness before the first beat
const RELEASE_TIME = 5.0;   // s after the last beat
const N_BEATS = 64;         // two passes through the 32-beat chorale

let host = "127.0.0.1";
let port = 8000;

// ---------------------------------------------------------------- OSC encoding
function oscString(s) {
    const b = Buffer.from(s + "\0", "utf8");
    const pad = (4 - (b.length % 4)) % 4;
    return Buffer.concat([b, Buffer.alloc(pad)]);
}
function oscMessage(address, args) {
    let tags = ",";
    const parts = [];
    for (const a of args) {
        if (typeof a === "string") { tags += "s"; parts.push(oscString(a)); }
        else { tags += "f"; const b = Buffer.alloc(4); b.writeFloatBE(a, 0); parts.push(b); }
    }
    return Buffer.concat([oscString(address), oscString(tags), ...parts]);
}

// ---------------------------------------------------------------- the score of gestures
// Everything is written in musical time (beat number), like a conductor's score.
const SECTIONS = [
    { from: 0,  to: 12, text: "1  Opening: piano, a narrow choir straight ahead" },
    { from: 12, to: 28, text: "2  Crescendo: the left hand carries the choir to your left" },
    { from: 28, to: 48, text: "3  Climax: the palm opens, the choir surrounds you and turns behind you" },
    { from: 48, to: 64, text: "4  Diminuendo: the palm closes on your right, the choir returns to the front" },
];

const lerp = (a, b, t) => a + (b - a) * t;
const ease = (t) => 0.5 - 0.5 * Math.cos(Math.PI * Math.min(1, Math.max(0, t)));

// piecewise curve over beat position b: keys = [[beat, value], ...], eased between keys
function curve(keys, b) {
    if (b <= keys[0][0]) return keys[0][1];
    for (let i = 1; i < keys.length; i++) {
        if (b <= keys[i][0]) {
            const [b0, v0] = keys[i - 1], [b1, v1] = keys[i];
            return lerp(v0, v1, ease((b - b0) / (b1 - b0)));
        }
    }
    return keys[keys.length - 1][1];
}

const TEMPO = [[0, 72], [12, 72], [28, 80], [32, 84], [48, 82], [56, 72], [64, 58]];
const PEAK  = [[0, 8], [12, 8.5], [28, 22], [32, 25], [46, 25], [56, 12], [64, 7]];   // ictus acceleration, m/s^2
const AZ    = [[0, 0], [12, 0], [26, 90], [30, 90], [46, 270], [52, 270], [62, 360]];    // left-hand yaw, deg (continuous)
const EL    = [[0, 0], [12, 0], [28, 15], [36, 30], [46, 15], [56, 0]];                   // left-hand pitch, deg
const ROLL  = [[0, 15], [12, 15], [26, 35], [29, 35], [33, 150], [46, 150], [52, 20], [62, 15]]; // palm opening, deg
const LEAN  = [[0, -4], [12, -4], [28, 4], [33, 12], [46, 12], [54, -2], [62, -7]];      // torso pitch, deg (+ = back)

function buildBeatTimes() {
    const t = [];
    let now = PREP_TIME;
    for (let i = 0; i < N_BEATS; i++) {
        t.push(now);
        now += 60 / curve(TEMPO, i);
    }
    return t;
}

// ---------------------------------------------------------------- player
let sock = null, timer = null, beatTimes = [], startNs = 0n, frame = 0, lastSection = -1, endTime = 0;
let noiseSeed = 12345;
function rnd() { noiseSeed = (noiseSeed * 1103515245 + 12345) & 0x7fffffff; return noiseSeed / 0x7fffffff; }
function gauss() { return Math.sqrt(-2 * Math.log(rnd() + 1e-12)) * Math.cos(2 * Math.PI * rnd()); }

function say(kind, text) {
    if (maxApi) maxApi.outlet(kind, text);
    else console.log(`[${kind}] ${text}`);
}

function send(address, args) {
    sock.send(oscMessage(address, args), port, host);
}

// continuous beat position at time t (fractional beat index)
function beatPosition(t) {
    if (t <= beatTimes[0]) return 0;
    for (let i = 1; i < beatTimes.length; i++) {
        if (t < beatTimes[i]) return (i - 1) + (t - beatTimes[i - 1]) / (beatTimes[i] - beatTimes[i - 1]);
    }
    return N_BEATS - 1 + Math.min(1, (t - beatTimes[N_BEATS - 1]) / 1.0);
}

function renderFrame(t) {
    const b = beatPosition(t);
    const beating = t >= beatTimes[0] - 0.4 && t <= beatTimes[N_BEATS - 1] + 0.3;

    // right hand: smooth pattern motion + a sharp deceleration peak at each ictus
    let ax = 0, ay = 0, az = 0;
    if (beating) {
        const peak = curve(PEAK, b);
        const ph = 2 * Math.PI * b;
        ax = 0.18 * peak * Math.sin(ph);
        ay = 0.12 * peak * Math.sin(2 * ph + 0.7);
        az = 0.15 * peak * Math.cos(ph);
        for (let i = 0; i < N_BEATS; i++) {
            const dt = t - beatTimes[i];
            if (dt > -0.08 && dt < 0.08) {
                const accent = (i % 4 === 0) ? 1.12 : 1.0;
                const p = curve(PEAK, i) * accent * Math.exp(-0.5 * (dt / 0.018) ** 2);
                az += p * 0.95; ax += p * 0.25;
            }
        }
    }
    ax += 0.25 * gauss(); ay += 0.25 * gauss(); az += 0.25 * gauss();
    send("/conductor/right/acc", [ax, ay, az]);
    send("/conductor/right/gyro", [ax * 9, ay * 9, az * 6]);

    // free hand: direction (yaw/pitch) and palm opening (roll), with a little human tremor
    let yaw = curve(AZ, b) + 0.8 * gauss();
    yaw = ((yaw + 180) % 360 + 360) % 360 - 180;
    send("/conductor/left/euler", [yaw, curve(EL, b) + 0.5 * gauss(), curve(ROLL, b) + 0.8 * gauss()]);

    // torso: lean back = more diffuse sound
    send("/conductor/torso/euler", [0.5 * gauss(), curve(LEAN, b) + 0.3 * gauss(), 0.3 * gauss()]);

    // section captions
    const idx = SECTIONS.findIndex((s) => b >= s.from && b < s.to);
    const sec = t < beatTimes[0] ? -2 : (idx < 0 ? -3 : idx);
    if (sec !== lastSection) {
        lastSection = sec;
        if (sec === -2) say("section", "0  Preparation: the conductor raises the baton");
        else if (sec === -3) say("section", "5  Cut-off: the baton stops, the choir releases");
        else say("section", SECTIONS[sec].text);
    }
}

function play() {
    stop(true);
    sock = dgram.createSocket("udp4");
    beatTimes = buildBeatTimes();
    endTime = beatTimes[N_BEATS - 1] + RELEASE_TIME;
    frame = 0; lastSection = -1; noiseSeed = 12345;
    send("/conductor/cue", ["reset"]);
    say("status", `playing ${endTime.toFixed(0)} s demo -> ${host}:${port}`);
    startNs = process.hrtime.bigint();
    timer = setInterval(() => {
        const t = Number(process.hrtime.bigint() - startNs) / 1e9;
        while (frame / FRAME_RATE <= t) {
            const ft = frame / FRAME_RATE;
            if (ft > endTime) { finish(); return; }
            renderFrame(ft);
            frame++;
        }
    }, 4);
}

function finish() {
    send("/conductor/cue", ["end"]);
    say("section", "Finished. Press Play to run it again.");
    stop(false);
}

function stop(quiet) {
    if (timer) { clearInterval(timer); timer = null; }
    if (sock) { const s = sock; sock = null; setTimeout(() => s.close(), 50); }
    if (!quiet) say("status", "stopped");
    if (!maxApi && quiet === false) setTimeout(() => process.exit(0), 100);
}

// ---------------------------------------------------------------- entry points
if (maxApi) {
    maxApi.addHandler("play", () => play());
    maxApi.addHandler("stop", () => { stop(false); say("section", "Stopped."); });
    maxApi.addHandler("port", (p) => { port = Number(p); say("status", `OSC target ${host}:${port}`); });
    maxApi.addHandler("host", (h) => { host = String(h); say("status", `OSC target ${host}:${port}`); });
    say("status", "simulator ready");
} else {
    const argv = process.argv.slice(2);
    for (let i = 0; i < argv.length; i++) {
        if (argv[i] === "--port") port = Number(argv[++i]);
        else if (argv[i] === "--host") host = String(argv[++i]);
    }
    play();
}
