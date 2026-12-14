/*
 * chorale_score.js  -  beat-stepped score follower
 * Each detected ictus plays the next chord of a short four-voice chorale
 * (original 8-bar progression in D major, 4/4, one chord per beat).
 * The conductor therefore controls tempo, rubato, dynamics and cut-offs directly.
 *
 * Input   beat <energy 0..1> <bpm>   |   reset   |   release
 * Outlets 0 -> ensemble gen~   n1 n2 n3 n4 (MIDI notes: soprano, alto, tenor, bass)
 *         1 -> [line~]         articulation envelope (target/time pairs)
 *         2 -> conductor_view  pos <bar> <beat> <chord>
 *
 * Edit SCORE below to conduct your own music: one row per beat, [S, A, T, B] MIDI notes.
 */

inlets = 1;
outlets = 3;

var SCORE = [
    // bar 1
    [69, 66, 62, 50], [71, 67, 62, 47], [71, 67, 64, 52], [69, 64, 61, 45],
    // bar 2
    [66, 62, 59, 47], [67, 62, 59, 43], [66, 62, 57, 45], [64, 61, 55, 45],
    // bar 3
    [66, 62, 57, 50], [69, 61, 57, 49], [74, 66, 59, 47], [69, 66, 62, 45],
    // bar 4
    [71, 67, 62, 43], [71, 67, 62, 40], [69, 64, 61, 45], [67, 64, 61, 45],
    // bar 5
    [66, 62, 57, 50], [66, 62, 59, 50], [67, 62, 59, 43], [67, 62, 58, 46],
    // bar 6
    [66, 62, 57, 45], [66, 63, 59, 51], [67, 64, 59, 52], [67, 64, 61, 45],
    // bar 7
    [66, 62, 57, 50], [67, 62, 59, 47], [69, 64, 57, 49], [74, 66, 57, 50],
    // bar 8
    [71, 67, 62, 43], [69, 64, 61, 45], [66, 62, 57, 38], [66, 62, 57, 38]
];

var CHORDS = [
    "D", "G/B", "Em", "A",
    "Bm", "G", "D/A", "A7",
    "D", "F#m/C#", "Bm", "D/A",
    "G", "Em7", "A", "A7",
    "D", "Bm/D", "G", "Gm/Bb",
    "D/A", "B7/D#", "Em", "A7",
    "D", "G/B", "A/C#", "D",
    "G", "A", "D", "D"
];

var BEATS_PER_BAR = 4;
var index = -1;
var releaseTask = new Task(release, this);

function beat(energy, bpm) {
    index = (index + 1) % SCORE.length;
    var chord = SCORE[index];
    for (var v = 0; v < 4; v++) outlet(0, "n" + (v + 1), chord[v]);

    var downbeat = (index % BEATS_PER_BAR) == 0;
    var peak = 0.1 + 0.9 * energy;             // about 11 dB between piano and forte beats
    if (downbeat) peak = Math.min(1.0, peak * 1.12);
    var sustain = peak * 0.62;
    var attack = 10 + 35 * (1 - energy);       // soft beats speak more gently
    var decay = 260;
    outlet(1, peak, attack, sustain, decay);

    outlet(2, "pos", Math.floor(index / BEATS_PER_BAR) + 1, (index % BEATS_PER_BAR) + 1, CHORDS[index]);

    // no further beat -> the ensemble releases (a conductor's cut-off)
    var ioi = bpm > 0 ? 60000 / bpm : 1000;
    releaseTask.cancel();
    releaseTask.schedule(Math.max(1200, 2.2 * ioi));
}

function release() {
    outlet(1, 0.0, 1800);
    outlet(2, "pos", 0, 0, "-");
}

function reset() {
    index = -1;
    releaseTask.cancel();
    outlet(1, 0.0, 120);          // silence any chord still sounding (Stop -> Play within the release time)
    outlet(2, "pos", 0, 0, "-");
}
