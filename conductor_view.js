/*
 * conductor_view.js  -  jsui display for the conducting demo
 * Top view of the listener (front = up, left = screen left). Ring = horizon, centre = overhead.
 * Shows the four voices (S A T B), the spread sector, beats, tempo, score position and sensor status.
 * Mouse: click or drag inside the circle to move the ensemble (manual "left hand").
 *
 * Messages: center az el spread reverb | beat e | bpm v | pos bar beat chord | intensity v
 *           rate hz | section text... | status text | rec on name
 * Outlet:   drag az el
 */

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var VOICES = [
    { name: "S", off: 0.375,  col: [0.98, 0.55, 0.45] },
    { name: "A", off: 0.125,  col: [0.98, 0.80, 0.40] },
    { name: "T", off: -0.125, col: [0.45, 0.80, 0.95] },
    { name: "B", off: -0.375, col: [0.68, 0.58, 0.98] }
];
var BG = [0.11, 0.12, 0.15];
var FG = [0.92, 0.94, 0.96];
var DIM = [0.55, 0.60, 0.68];
var ACCENT = [0.33, 0.78, 0.72];

var target = { az: 0, el: 0, spread: 30, reverb: 0.2 };
var shown = { x: 1, y: 0, z: 0, spread: 30, reverb: 0.2 };
var flash = 0, beatEnergy = 0, energyBar = 0;
var tempo = 0, bar = 0, beatInBar = 0, chord = "-";
var motion = 0, imuRate = 0, lastRateTime = 0;
var sectionText = "Press  Play  for the 60-s demo, or drag in the circle and press SPACE to beat.";
var simStatus = "";
var recOn = 0, recName = "";

var anim = new Task(tick, this);
anim.interval = 33;
anim.repeat();

function deg(r) { return r * 180 / Math.PI; }
function rad(d) { return d * Math.PI / 180; }
function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }

// ---------------- messages ----------------
function center(a, e, s, r) { target.az = a; target.el = e; target.spread = s; target.reverb = r; }
function beat(e) { flash = 1; beatEnergy = e; energyBar = Math.max(energyBar, e); }
function bpm(v) { tempo = v; }
function pos(b, bt, c) { bar = b; beatInBar = bt; chord = (c === undefined) ? "-" : String(c); }
function intensity(v) { motion = v; }
function rate(v) { imuRate = v; lastRateTime = new Date().getTime(); }
function section() { sectionText = arrayfromargs(arguments).join(" "); }
function status() { simStatus = arrayfromargs(arguments).join(" "); }
function rec(on, name) { recOn = on; recName = name ? String(name) : ""; }

// ---------------- animation ----------------
function tick() {
    var t = target;
    var tx = Math.cos(rad(t.el)) * Math.cos(rad(t.az));
    var ty = Math.cos(rad(t.el)) * Math.sin(rad(t.az));
    var tz = Math.sin(rad(t.el));
    var k = 0.25;
    shown.x += (tx - shown.x) * k; shown.y += (ty - shown.y) * k; shown.z += (tz - shown.z) * k;
    shown.spread += (t.spread - shown.spread) * k;
    shown.reverb += (t.reverb - shown.reverb) * k;
    flash *= 0.86;
    energyBar *= 0.97;
    mgraphics.redraw();
}

function shownAzEl() {
    var n = Math.sqrt(shown.x * shown.x + shown.y * shown.y + shown.z * shown.z);
    if (n < 1e-6) return [0, 0];
    return [deg(Math.atan2(shown.y, shown.x)), deg(Math.asin(clamp(shown.z / n, -1, 1)))];
}

// ---------------- geometry ----------------
function geom() {
    var s = mgraphics.size;
    var w = s[0], h = s[1];
    var R = Math.min(h * 0.5 - 40, (w - 190) * 0.5 - 16);
    return { w: w, h: h, cx: 16 + R + 14, cy: h * 0.5 - 8, R: R, info: 16 + 2 * R + 46 };
}

// az (deg, + = left), el (deg) -> screen point. Front is up.
function toScreen(g, a, e) {
    var r = g.R * (1 - e / 90);
    return [g.cx - r * Math.sin(rad(a)), g.cy - r * Math.cos(rad(a))];
}

// ---------------- drawing helpers ----------------
function rgba(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
function text(str, x, y, size, c, a, bold) {
    mgraphics.select_font_face(bold ? "Arial Bold" : "Arial");
    mgraphics.set_font_size(size);
    rgba(c, a);
    mgraphics.move_to(x, y);
    mgraphics.show_text(str);
}
function textCentered(str, x, y, size, c, a, bold) {
    mgraphics.select_font_face(bold ? "Arial Bold" : "Arial");
    mgraphics.set_font_size(size);
    var m = mgraphics.text_measure(str);
    text(str, x - m[0] / 2, y, size, c, a, bold);
}
function circle(x, y, r) { mgraphics.ellipse(x - r, y - r, 2 * r, 2 * r); }
function bar01(x, y, w, h, v, c) {
    rgba([1, 1, 1], 0.08); mgraphics.rectangle_rounded(x, y, w, h, 4, 4); mgraphics.fill();
    rgba(c, 0.95); mgraphics.rectangle_rounded(x, y, Math.max(h, w * clamp(v, 0, 1)), h, 4, 4); mgraphics.fill();
}

// ---------------- paint ----------------
function paint() {
    var g = geom();
    rgba(BG); mgraphics.rectangle(0, 0, g.w, g.h); mgraphics.fill();

    // reverberant halo: the diffuse field grows with torso lean
    var rv = clamp(shown.reverb / 0.8, 0, 1);
    for (var i = 6; i >= 1; i--) {
        rgba(ACCENT, 0.035 * rv * (7 - i));
        circle(g.cx, g.cy, g.R + 3 * i * (0.5 + rv));
        mgraphics.fill();
    }

    // dome: horizon ring + 30/60 deg elevation rings
    rgba([0.16, 0.18, 0.22]); circle(g.cx, g.cy, g.R); mgraphics.fill();
    mgraphics.set_line_width(1);
    rgba(DIM, 0.35);
    circle(g.cx, g.cy, g.R); mgraphics.stroke();
    rgba(DIM, 0.18);
    circle(g.cx, g.cy, g.R * 2 / 3); mgraphics.stroke();
    circle(g.cx, g.cy, g.R / 3); mgraphics.stroke();
    mgraphics.move_to(g.cx - g.R, g.cy); mgraphics.line_to(g.cx + g.R, g.cy); mgraphics.stroke();
    mgraphics.move_to(g.cx, g.cy - g.R); mgraphics.line_to(g.cx, g.cy + g.R); mgraphics.stroke();
    text("30°", g.cx + 4, g.cy - g.R * 2 / 3 + 12, 9, DIM, 0.6);
    text("60°", g.cx + 4, g.cy - g.R / 3 + 12, 9, DIM, 0.6);
    textCentered("FRONT", g.cx, g.cy - g.R - 8, 11, DIM, 0.9, true);
    textCentered("BACK", g.cx, g.cy + g.R + 18, 11, DIM, 0.6, true);
    text("L", g.cx - g.R - 16, g.cy + 4, 11, DIM, 0.8, true);
    text("R", g.cx + g.R + 7, g.cy + 4, 11, DIM, 0.8, true);

    var ae = shownAzEl();
    var az = ae[0], el = ae[1], sp = shown.spread;

    // spread sector at the current elevation
    var rr = g.R * (1 - el / 90);
    rgba(ACCENT, 0.10 + 0.10 * flash);
    if (sp >= 350) {
        circle(g.cx, g.cy, rr);                   // full envelopment: no seam
    } else {
        mgraphics.move_to(g.cx, g.cy);
        var steps = 48;
        for (var s = 0; s <= steps; s++) {
            var a = az - sp / 2 + sp * s / steps;
            var p = toScreen(g, a, el);
            mgraphics.line_to(p[0], p[1]);
        }
        mgraphics.close_path();
    }
    mgraphics.fill();

    // listener head (nose = front)
    rgba(FG, 0.12 + 0.5 * flash * beatEnergy);
    circle(g.cx, g.cy, 18 + 26 * (1 - flash)); mgraphics.set_line_width(2); mgraphics.stroke();
    rgba([0.30, 0.33, 0.40]);
    circle(g.cx, g.cy, 14); mgraphics.fill();
    mgraphics.move_to(g.cx - 5, g.cy - 12); mgraphics.line_to(g.cx, g.cy - 21); mgraphics.line_to(g.cx + 5, g.cy - 12);
    mgraphics.close_path(); mgraphics.fill();
    mgraphics.rectangle_rounded(g.cx - 18, g.cy - 5, 5, 10, 2, 2); mgraphics.fill();
    mgraphics.rectangle_rounded(g.cx + 13, g.cy - 5, 5, 10, 2, 2); mgraphics.fill();

    // voices
    for (var v = 0; v < VOICES.length; v++) {
        var vo = VOICES[v];
        var q = toScreen(g, az + vo.off * sp, el);
        var rad0 = 10 + 7 * flash * (0.4 + beatEnergy);
        rgba(vo.col, 0.22); circle(q[0], q[1], rad0 + 7); mgraphics.fill();
        rgba(vo.col, 1); circle(q[0], q[1], rad0); mgraphics.fill();
        textCentered(vo.name, q[0], q[1] + 4, 11, BG, 1, true);
    }

    // ---------------- info column ----------------
    var x = g.info, y = 26;
    text("TEMPO", x, y, 10, DIM, 1, true);
    text(tempo > 0 ? Math.round(tempo) + "" : "--", x, y + 30, 28, FG, 1, true);
    text("bpm", x + 62, y + 30, 11, DIM, 1);
    y += 50;
    text("BAR | BEAT", x, y, 10, DIM, 1, true);
    text(bar > 0 ? (bar + "  |  " + beatInBar) : "--", x, y + 22, 18, FG, 1, true);
    text(chord, x + 82, y + 22, 14, ACCENT, 1, true);
    y += 42;
    text("BEAT ENERGY (right hand)", x, y, 10, DIM, 1, true);
    bar01(x, y + 7, 150, 9, energyBar, [0.98, 0.70, 0.35]);
    y += 30;
    text("MOTION (right hand)", x, y, 10, DIM, 1, true);
    bar01(x, y + 7, 150, 9, motion, [0.95, 0.85, 0.45]);
    y += 34;
    text("SPACE (left hand + torso)", x, y, 10, DIM, 1, true);
    text("azimuth   " + Math.round(target.az) + "°", x, y + 18, 12, FG);
    text("elevation " + Math.round(target.el) + "°", x, y + 34, 12, FG);
    text("spread    " + Math.round(target.spread) + "°", x, y + 50, 12, FG);
    text("reverb    " + target.reverb.toFixed(2), x, y + 66, 12, FG);
    y += 90;
    var live = (new Date().getTime() - lastRateTime) < 2500 && imuRate > 0;
    text("IMU STREAM", x, y, 10, DIM, 1, true);
    rgba(live ? ACCENT : [0.5, 0.5, 0.5]); circle(x + 5, y + 14, 5); mgraphics.fill();
    text(live ? (imuRate + " Hz  OSC :8000") : "no sensor data", x + 16, y + 18, 12, live ? FG : DIM);
    if (simStatus) text(simStatus, x, y + 36, 11, DIM);
    y += 52;
    if (recOn) {
        rgba([0.95, 0.30, 0.30]); circle(x + 5, y + 4, 6); mgraphics.fill();
        text("REC", x + 16, y + 9, 12, [0.95, 0.30, 0.30], 1, true);
        text(recName, x, y + 26, 9, DIM);
    } else if (recName) {
        text("saved: " + recName, x, y + 9, 9, DIM);
    }

    // section / hint line
    text(sectionText, 16, g.h - 12, 12, FG, 0.9);
}

// ---------------- mouse = manual left hand ----------------
function mouseToSpace(x, y) {
    var g = geom();
    var dx = x - g.cx, dy = y - g.cy;
    var r = Math.sqrt(dx * dx + dy * dy) / g.R;
    if (r > 1.25) return;
    var a = deg(Math.atan2(-dx, -dy));
    var e = clamp(90 * (1 - r), -20, 75);
    outlet(0, "drag", a, e);
}

function onclick(x, y, but, cmd, shift, capslock, option, ctrl) { mouseToSpace(x, y); }
function ondrag(x, y, but, cmd, shift, capslock, option, ctrl) { if (but) mouseToSpace(x, y); }
