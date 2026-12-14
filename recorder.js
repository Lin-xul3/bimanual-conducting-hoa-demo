/*
 * recorder.js  -  one switch records two files of the same take into ./recordings/
 *   <time>_binaural.wav                    2 ch, headphone mix
 *   <time>_ambiX_O3_ACN_SN3D.wav           16 ch, 3rd-order ambiX (decode later on any loudspeaker array)
 *
 * Input   1 = start, 0 = stop
 * Outlets 0 -> [sfrecord~ 2]   1 -> [sfrecord~ 16]   2 -> conductor_view (rec ...)
 */

inlets = 1;
outlets = 3;

var recording = false;
var current = "";

function pad(n) { return (n < 10 ? "0" : "") + n; }

function stamp() {
    var d = new Date();
    return d.getFullYear() + pad(d.getMonth() + 1) + pad(d.getDate()) + "_" +
        pad(d.getHours()) + pad(d.getMinutes()) + pad(d.getSeconds());
}

function folder() {
    var f = this.patcher.filepath;            // e.g. "Macintosh HD:/Users/.../conducting_hoa_demo.maxpat"
    if (!f) return "";
    return f.substring(0, f.lastIndexOf("/") + 1) + "recordings/";
}

function msg_int(v) {
    if (v && !recording) start();
    else if (!v && recording) stop();
}

function start() {
    var dir = folder();
    if (!dir) { post("recorder: save the patch first\n"); return; }
    current = stamp();
    outlet(0, "samptype", "int24");
    outlet(1, "samptype", "int24");
    outlet(0, "open", dir + current + "_binaural.wav");
    outlet(1, "open", dir + current + "_ambiX_O3_ACN_SN3D.wav");
    outlet(0, 1);
    outlet(1, 1);
    recording = true;
    outlet(2, "rec", 1, "recordings/" + current);
    post("recorder: recording " + dir + current + "_*.wav\n");
}

function stop() {
    outlet(0, 0);
    outlet(1, 0);
    recording = false;
    outlet(2, "rec", 0, "recordings/" + current);
    post("recorder: saved " + current + "\n");
}
