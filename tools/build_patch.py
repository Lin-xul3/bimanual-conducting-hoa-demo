"""Generates conducting_hoa_demo.maxpat (three gen~ DSP blocks + UI) for Max 9.

Run:  python3 tools/build_patch.py      (pure Python 3, no packages)
Note: this OVERWRITES ../conducting_hoa_demo.maxpat. If you have edited the patch in Max,
      save it under another name first, or copy only the gen~ code you need.
"""
import json, math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from hoa_math import (sh3, SPEAKERS, MAXRE, decoder_matrix, ear_params, shelf_gain_db,
                      HEAD_A, SOUND_C, OMEGA0, NCH, ACN_N, hadamard, fdn_gains,
                      FDN_LEN, FDN_SIGN, FDN_DAMP_HZ, DIFFUSE_W, WET_GAIN)

OUT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def num(x):
    s = "%.9f" % x
    s = s.rstrip("0").rstrip(".")
    if s in ("-0", "", "-"):
        s = "0"
    if "." not in s:
        s += ".0"
    return s


def signed(c, expr):
    """' + 0.5*expr' / ' - 0.5*expr' (never '+ -')."""
    return (" - " if c < 0 else " + ") + num(abs(c)) + "*" + expr


def lincomb(pairs):
    """sum of c*expr without '+ -' sequences."""
    out = ""
    for c, e in pairs:
        out += signed(c, e)
    out = out.strip()
    return out[2:] if out.startswith("+ ") else "-" + out[2:] if out.startswith("- ") else out


def sh_exprs(x, y, z):
    """SN3D/ACN harmonics 1..15 as GenExpr strings (channel 0 is 1)."""
    return [
        None,
        f"{y}", f"{z}", f"{x}",
        f"1.732050808*{x}*{y}", f"1.732050808*{y}*{z}", f"0.5*(3*{z}*{z} - 1)",
        f"1.732050808*{x}*{z}", f"0.866025404*({x}*{x} - {y}*{y})",
        f"0.790569415*{y}*(3*{x}*{x} - {y}*{y})", f"3.872983346*{x}*{y}*{z}",
        f"0.612372436*{y}*(5*{z}*{z} - 1)", f"0.5*{z}*(5*{z}*{z} - 3)",
        f"0.612372436*{x}*(5*{z}*{z} - 1)", f"1.936491673*{z}*({x}*{x} - {y}*{y})",
        f"0.790569415*{x}*({x}*{x} - 3*{y}*{y})",
    ]


# ------------------------------------------------------------------ gen~ 1: ensemble
VOICE_NOTES = [69, 66, 62, 50]
VOICE_LEVEL = [0.155, 0.135, 0.135, 0.18]
VIB_RATE = [4.7, 5.1, 5.4, 4.9]
DETUNE = [0.0031, 0.0027, 0.0034, 0.0024]


def gen_ensemble():
    L = ["// ENSEMBLE  four chorale voices (S A T B), one per output.",
         "// Each voice: two detuned band-limited saws (polyBLEP) -> 2-pole TPT state-variable low-pass.",
         "// in1 = articulation envelope from [line~] (beat-driven).",
         "// Params: n1..n4 = MIDI notes (set per beat by chorale_score.js); bright = 0..1 (right-hand energy).",
         ""]
    for i, n in enumerate(VOICE_NOTES, 1):
        L.append(f"Param n{i}({n});")
    L.append("Param bright(0.3);")
    for i, n in enumerate(VOICE_NOTES, 1):
        f0 = 440 * 2 ** ((n - 69) / 12)
        L.append(f"History fq{i}({num(f0)});")
        L.append(f"History pa{i}({num(0.11 * i)}); History pb{i}({num(0.37 * i % 1)}); History lv{i}({num(0.23 * i)});")
        L.append(f"History sa{i}(0); History sb{i}(0);")
    L.append("History brs(0.3);")
    L += ["",
          "glide = 1 - exp(-1/(0.025*samplerate));",
          "kb = 1 - exp(-1/(0.06*samplerate));",
          "brn = brs + (clamp(bright, 0, 1) - brs)*kb;",
          "brs = brn;",
          "fc = clamp(160 + 900*brn + 5600*brn*brn, 60, 0.42*samplerate);",
          "gg = tan(pi*fc/samplerate);",
          "ca = 1/(1 + gg*(gg + 1.25));",
          "cb = gg*ca;",
          "cc = gg*cb;",
          "envl = clamp(in1, 0, 1);"]
    for i in range(1, 5):
        d = DETUNE[i - 1]
        L += ["",
              f"// voice {i}",
              f"fn{i} = fq{i} + (mtof(n{i}) - fq{i})*glide;",
              f"fq{i} = fn{i};",
              f"vq{i} = fract(lv{i} + {num(VIB_RATE[i-1])}/samplerate);",
              f"lv{i} = vq{i};",
              f"fv{i} = fn{i}*(1 + 0.0022*sin(twopi*vq{i}));",
              f"ia{i} = fv{i}*{num(1 + d)}/samplerate;",
              f"ib{i} = fv{i}*{num(1 - d)}/samplerate;",
              f"qa{i} = fract(pa{i} + ia{i});",
              f"pa{i} = qa{i};",
              f"qb{i} = fract(pb{i} + ib{i});",
              f"pb{i} = qb{i};",
              f"ta{i} = qa{i}/ia{i};",
              f"ua{i} = (qa{i} - 1)/ia{i};",
              f"ba{i} = (qa{i} < ia{i}) ? (ta{i} + ta{i} - ta{i}*ta{i} - 1) : ((qa{i} > 1 - ia{i}) ? (ua{i}*ua{i} + ua{i} + ua{i} + 1) : 0);",
              f"tb{i} = qb{i}/ib{i};",
              f"ub{i} = (qb{i} - 1)/ib{i};",
              f"bb{i} = (qb{i} < ib{i}) ? (tb{i} + tb{i} - tb{i}*tb{i} - 1) : ((qb{i} > 1 - ib{i}) ? (ub{i}*ub{i} + ub{i} + ub{i} + 1) : 0);",
              f"xs{i} = 0.5*((2*qa{i} - 1 - ba{i}) + (2*qb{i} - 1 - bb{i}));",
              f"w3v{i} = xs{i} - sb{i};",
              f"w1v{i} = ca*sa{i} + cb*w3v{i};",
              f"w2v{i} = sb{i} + cb*sa{i} + cc*w3v{i};",
              f"sa{i} = 2*w1v{i} - sa{i};",
              f"sb{i} = 2*w2v{i} - sb{i};",
              f"out{i} = w2v{i}*envl*{num(VOICE_LEVEL[i-1])};"]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ gen~ 2: HOA encoder + diffuse reverb
VOICE_OFFSET = [0.375, 0.125, -0.125, -0.375]   # S A T B, fraction of spread (+ = left)
NFDN = len(FDN_LEN)                              # 16 lines -> 16 ambiX channels (constants in hoa_math.py)


def gen_encoder():
    L = ["// HOA ENCODER  3rd order, ambiX (ACN channel order, SN3D normalisation), 16 channels.",
         "// out1..16 = ambiX to the 16-ch recorder; out17..32 = the same ambiX to the binaural decoder",
         "// (two identical copies, only so that the patch cords to the two objects do not cross).",
         "// in1..in4 = voices S A T B. Each voice sits at azim + offset*spread, elev.",
         "// Directions are smoothed as unit vectors (no jumps at +-180 deg).",
         "// Diffuse field: 16-line Hadamard feedback delay network; line k feeds ambiX channel ACN k-1 directly,",
         "// scaled by the SN3D diffuse-field weight 1/sqrt(2n+1) -> isotropic up to 3rd order.",
         "// Params: azim, elev (deg; + azim = left), spread (deg), reverb (0..1).",
         "",
         "Param azim(0);", "Param elev(0);", "Param spread(30);", "Param reverb(0.2);"]
    for i in range(1, 5):
        L.append(f"History vx{i}(1); History vy{i}(0); History vz{i}(0);")
    L.append("History rvs(0.2);")
    for j in range(1, NFDN + 1):
        L.append(f"History dmp{j}(0);")
    for j in range(1, NFDN + 1):
        L.append(f"Delay fdn{j}(32768);")
    L += ["",
          "ks = 1 - exp(-twopi*3/samplerate);",
          "rvn = rvs + (clamp(reverb, 0, 1) - rvs)*ks;",
          "rvs = rvn;",
          "eln = clamp(elev, -90, 90)*(pi/180);",
          "ce = cos(eln);",
          "se = sin(eln);"]
    for i in range(1, 5):
        L += ["",
              f"// voice {i} direction",
              f"an{i} = (azim{signed(VOICE_OFFSET[i-1], 'spread')})*(pi/180);",
              f"nx{i} = vx{i} + (ce*cos(an{i}) - vx{i})*ks;",
              f"ny{i} = vy{i} + (ce*sin(an{i}) - vy{i})*ks;",
              f"nz{i} = vz{i} + (se - vz{i})*ks;",
              f"vx{i} = nx{i};", f"vy{i} = ny{i};", f"vz{i} = nz{i};",
              f"nr{i} = 1/max(sqrt(nx{i}*nx{i} + ny{i}*ny{i} + nz{i}*nz{i}), 0.000001);",
              f"x{i} = nx{i}*nr{i};", f"y{i} = ny{i}*nr{i};", f"z{i} = nz{i}*nr{i};"]
        ex = sh_exprs(f"x{i}", f"y{i}", f"z{i}")
        for k in range(1, 16):
            L.append(f"h{k}v{i} = {ex[k]};")
    # FDN
    H = hadamard(NFDN)
    L += ["", f"// feedback delay network ({NFDN}x{NFDN} Hadamard / {num(math.sqrt(NFDN))}, one-pole damping, alternating injection)",
          "rin = (in1 + in2 + in3 + in4)*rvn*0.5;",
          f"kd = 1 - exp(-twopi*{num(FDN_DAMP_HZ)}/samplerate);"]
    for j in range(1, NFDN + 1):
        L.append(f"r{j} = fdn{j}.read({num(FDN_LEN[j-1])}*samplerate);")
        L.append(f"dn{j} = dmp{j} + (r{j} - dmp{j})*kd;")
        L.append(f"dmp{j} = dn{j};")
    for j in range(NFDN):
        terms = " ".join(("+ " if H[j][m] > 0 else "- ") + f"dn{m+1}" for m in range(NFDN))
        if terms.startswith("+ "):
            terms = terms[2:]
        L.append(f"mx{j+1} = {num(1 / math.sqrt(NFDN))}*({terms});")
    for j, g in enumerate(fdn_gains(FDN_LEN), 1):
        L.append(f"fdn{j}.write({'rin' if FDN_SIGN[j-1] > 0 else '0 - rin'} + {num(g)}*mx{j});")
    # outputs: dry voices + line k -> ACN k-1 with the diffuse-field weight
    L += ["", "// ambiX outputs: dry voices + diffuse field (WET_GAIN / sqrt(2n+1) per channel)"]
    for k in range(16):
        dry = " + ".join(f"in{i}" if k == 0 else f"in{i}*h{k}v{i}" for i in range(1, 5))
        L.append(f"amb{k+1} = {dry}{signed(WET_GAIN * DIFFUSE_W[k], f'dn{k+1}')};")
    L += [f"out{k+1} = amb{k+1};" for k in range(16)]
    L += [f"out{k+17} = amb{k+1};" for k in range(16)]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ gen~ 3: binaural decoder
XOVER = 1500.0
SHELF_FC = 3000.0


def gen_decoder():
    D = decoder_matrix(MAXRE)
    tau0 = HEAD_A / SOUND_C
    L = ["// BINAURAL DECODER  ambiX order 3 (16 inputs) -> headphones (2 outputs).",
         "// 1) max-rE quadrature decoder onto a 26-point Lebedev virtual loudspeaker array (exact to order 3).",
         "// 2) each virtual speaker -> spherical-head model (Brown & Duda 1998): interaural delay below 1.5 kHz,",
         "//    time-aligned above (avoids comb filtering), first-order head-shadow filter per ear,",
         "//    plus a gentle direction-dependent shelf (brighter above, duller behind).",
         "// Coefficients below are generated (see README). Head radius 8.75 cm, c = 343 m/s.",
         ""]
    for s in range(len(SPEAKERS)):
        L.append(f"History lps{s}(0); History lfl{s}(0); History lfr{s}(0); History lfc{s}(0);")
        L.append(f"History xl{s}(0); History yl{s}(0); History xr{s}(0); History yr{s}(0);")
    for s in range(len(SPEAKERS)):
        L.append(f"Delay sd{s}(256);")
    L += ["",
          f"cs = 1 - exp(-twopi*{num(SHELF_FC)}/samplerate);",
          f"cx = 1 - exp(-twopi*{num(XOVER)}/samplerate);",
          f"kk = samplerate/{num(OMEGA0)};",
          "iv = 1/(1 + kk);",
          "hsa = (1 - kk)*iv;",
          f"tc = {num(tau0)}*samplerate + 1;",
          "accl = 0;",
          "accr = 0;"]
    for s, (p, w) in enumerate(SPEAKERS):
        terms = [(D[s][k], f"in{k+1}") for k in range(NCH) if abs(D[s][k]) > 1e-9]
        tl, al = ear_params(p, +1)
        tr, ar = ear_params(p, -1)
        G = 10 ** (shelf_gain_db(p) / 20)
        L += ["", f"// virtual speaker {s}: ({p[0]:.3f}, {p[1]:.3f}, {p[2]:.3f})",
              f"sp{s} = {lincomb(terms)};"]
        if abs(G - 1) > 1e-6:
            L += [f"ls{s} = lps{s} + (sp{s} - lps{s})*cs;", f"lps{s} = ls{s};",
                  f"se{s} = sp{s}{signed(G - 1, f'(sp{s} - ls{s})')};"]
        else:
            L += [f"se{s} = sp{s};"]
        L += [f"dl{s} = sd{s}.read({num(tl)}*samplerate + 1);",
              f"dr{s} = sd{s}.read({num(tr)}*samplerate + 1);",
              f"dc{s} = sd{s}.read(tc);",
              f"sd{s}.write(se{s});",
              f"fl{s} = lfl{s} + (dl{s} - lfl{s})*cx;", f"lfl{s} = fl{s};",
              f"fr{s} = lfr{s} + (dr{s} - lfr{s})*cx;", f"lfr{s} = fr{s};",
              f"fc{s} = lfc{s} + (dc{s} - lfc{s})*cx;", f"lfc{s} = fc{s};",
              f"el{s} = fl{s} + dc{s} - fc{s};",
              f"er{s} = fr{s} + dc{s} - fc{s};",
              f"ol{s} = ((1 + {num(al)}*kk)*el{s} + (1 - {num(al)}*kk)*xl{s})*iv - hsa*yl{s};",
              f"xl{s} = el{s};", f"yl{s} = ol{s};",
              f"orr{s} = ((1 + {num(ar)}*kk)*er{s} + (1 - {num(ar)}*kk)*xr{s})*iv - hsa*yr{s};",
              f"xr{s} = er{s};", f"yr{s} = orr{s};",
              f"accl = accl + ol{s};",
              f"accr = accr + orr{s};"]
    L += ["", "out1 = accl;", "out2 = accr;"]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ patch builder
APPVERSION = {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1}
BG = [0.11, 0.12, 0.15, 1.0]
PANEL = [0.16, 0.18, 0.22, 1.0]
PANEL_BORDER = [0.30, 0.34, 0.42, 1.0]
FG = [0.93, 0.95, 0.97, 1.0]
DIM = [0.62, 0.67, 0.74, 1.0]
ACCENT = [0.33, 0.78, 0.72, 1.0]
BTN = [0.22, 0.25, 0.31, 1.0]


class Patch:
    def __init__(self):
        self.boxes, self.lines, self.n = [], [], 0

    def box(self, maxclass="newobj", text=None, rect=(0, 0, 100, 22), ins=1, outs=0, otypes=None, pres=None, **kw):
        self.n += 1
        bid = f"obj-{self.n}"
        b = {"id": bid, "maxclass": maxclass, "numinlets": ins, "numoutlets": outs,
             "patching_rect": [float(v) for v in rect]}
        if outs:
            b["outlettype"] = otypes if otypes else [""] * outs
        if text is not None:
            b["text"] = text
        if pres is not None:
            b["presentation"] = 1
            b["presentation_rect"] = [float(v) for v in pres]
        b.update(kw)
        self.boxes.append({"box": b})
        return bid

    def obj(self, text, x, y, w=None, ins=1, outs=1, otypes=None, **kw):
        w = w or max(40, 7 * len(text) + 16)
        return self.box("newobj", text, (x, y, w, 22), ins, outs, otypes, **kw)

    def msg(self, text, x, y, w=None, **kw):
        w = w or max(36, 7 * len(text) + 16)
        return self.box("message", text, (x, y, w, 22), 2, 1, [""], **kw)

    def comment(self, text, x, y, w, h=20, pres=None, size=12.0, color=FG, bold=False, **kw):
        extra = {"fontsize": size, "textcolor": color}
        if bold:
            extra["fontface"] = 1
        if "\n" in text:
            extra["linecount"] = text.count("\n") + 1
        extra.update(kw)
        return self.box("comment", text, (x, y, w, h), 1, 0, pres=pres, **extra)

    def connect(self, src, so, dst, di, mid=None):
        pl = {"source": [src, so], "destination": [dst, di]}
        if mid:
            pl["midpoints"] = [float(v) for v in mid]
        self.lines.append({"patchline": pl})

    def gen(self, code, nin, nout, x, y, w):
        sub = Patch()
        ins = [sub.box("newobj", f"in {k}", (20 + 60 * (k - 1), 20, 40, 22), 0, 1) for k in range(1, nin + 1)]
        cb = sub.box("codebox", None, (20, 70, 900, 600), nin, nout, [""] * nout,
                     code=code, fontface=0, fontname="<Monospaced>", fontsize=12.0)
        outs = [sub.box("newobj", f"out {k}", (20 + 60 * (k - 1), 700, 45, 22), 1, 0) for k in range(1, nout + 1)]
        for k, b in enumerate(ins):
            sub.connect(b, 0, cb, k)
        for k, b in enumerate(outs):
            sub.connect(cb, k, b, 0)
        patcher = {"fileversion": 1, "appversion": APPVERSION, "classnamespace": "dsp.gen",
                   "rect": [80.0, 80.0, 980.0, 780.0], "gridsize": [15.0, 15.0],
                   "boxes": sub.boxes, "lines": sub.lines}
        return self.box("newobj", "gen~", (x, y, w, 22), nin, nout, ["signal"] * nout, patcher=patcher)

    def panel(self, pres, n):
        return self.box("panel", None, (1900 + 30 * n, 20, 20, 20), 1, 0, pres=pres,
                        bgcolor=PANEL, border=1, bordercolor=PANEL_BORDER, rounded=8, mode=0, background=1)

    def textbutton(self, text, rect, pres, size=13.0):
        return self.box("textbutton", text, rect, 1, 3, ["", "", "int"], pres=pres,
                        bgcolor=BTN, bgoveroncolor=ACCENT, bgovercolor=[0.28, 0.32, 0.40, 1.0],
                        textcolor=FG, rounded=6.0, fontsize=size, fontface=1, parameter_enable=0)

    def slider(self, rect, pres, size, **kw):
        return self.box("slider", None, rect, 1, 1, [""], pres=pres, floatoutput=1, size=float(size),
                        orientation=1, bgcolor=[0.07, 0.08, 0.10, 1.0], knobcolor=ACCENT,
                        elementcolor=[0.40, 0.45, 0.52, 1.0], parameter_enable=0, **kw)


def build():
    P = Patch()
    # ---------------- presentation chrome ----------------
    P.panel((672, 64, 322, 112), 0)
    P.panel((672, 184, 322, 152), 1)
    P.panel((672, 344, 322, 124), 2)
    P.panel((672, 476, 322, 58), 3)

    P.comment("Bimanual Conducting Interface  →  3rd-order Ambisonics  →  Binaural",
              20, 10, 980, 28, pres=(16, 10, 980, 28), size=19.0, bold=True)
    P.comment("Right hand (baton) = beat & energy   ·   left hand + torso = direction, width, reverberance   ·   "
              "Max 9, no external packages   ·   Linsen Xu", 20, 38, 980, 20,
              pres=(16, 38, 980, 20), size=11.5, color=DIM)

    # Patching-view layout: signal flows top to bottom in one column starting at X.
    # The left gutter holds loadbang and the record control. Inputs reach the mapping
    # through [s hoa.gesture]; display data reaches the jsui through [s hoa.view];
    # the OSC remote control reaches its targets through [s hoa.rec/play/stop/vol].
    X = 160

    # ---------------- 1 input ----------------
    P.comment("1 · INPUT  (simulated IMUs via Node, real ESP32 IMUs via OSC/UDP :8000, or mouse + space bar)",
              20, 72, 680, 20, color=ACCENT, bold=True)
    # 1a  OSC in (sensors or simulator) + remote control
    udp = P.obj("udpreceive 8000", 20, 100, 120, ins=1, outs=1)
    remote = P.obj("route /demo/dsp /demo/record /demo/play /demo/stop /demo/volume", 20, 135, 480, ins=2, outs=6)
    P.comment("remote control:  /demo/dsp 0|1   /demo/record 0|1\n/demo/play   /demo/stop   /demo/volume 0..1",
              515, 100, 240, 32, color=DIM, size=11.0)
    ox = [20 + 9.5 + k * (480 - 19) / 5 for k in range(6)]          # route outlet x positions
    dsp_sel = P.obj("sel 0 1", 20, 180, 60, ins=3, outs=3, otypes=["bang", "bang", ""])
    m_dsp_off = P.msg("; dsp stop", 20, 215, 82)
    m_dsp_on = P.msg("; dsp start", 112, 215)
    s_rec = P.obj("s hoa.rec", ox[1] - 9.5, 180, 79, outs=0)
    s_play = P.obj("s hoa.play", ox[2] - 9.5, 180, 86, outs=0)
    s_stop = P.obj("s hoa.stop", ox[3] - 9.5, 180, 86, outs=0)
    s_vol = P.obj("s hoa.vol", ox[4] - 9.5, 180, 79, outs=0)
    s_g_osc = P.obj("s hoa.gesture", ox[5] - 9.5, 180, 107, outs=0)
    P.connect(udp, 0, remote, 0)
    P.connect(remote, 0, dsp_sel, 0)
    P.connect(dsp_sel, 0, m_dsp_off, 0)
    P.connect(dsp_sel, 1, m_dsp_on, 0)
    for k, dst in enumerate((s_rec, s_play, s_stop, s_vol, s_g_osc), 1):
        P.connect(remote, k, dst, 0)

    # 1b  simulator (Node for Max): sends the same OSC messages as the ESP32 IMUs
    tb_play = P.textbutton("▶  Play the 60-second demo", (20, 260, 190, 30), (684, 210, 196, 30))
    r_play = P.obj("r hoa.play", 220, 272, 86)
    tb_stop = P.textbutton("■  Stop", (330, 260, 80, 30), (888, 210, 94, 30))
    r_stop = P.obj("r hoa.stop", 420, 272, 86)
    m_play = P.msg("play", 20, 305)
    m_stop = P.msg("stop", 330, 305)
    node = P.box("newobj", "node.script simulator.js @autostart 1", (20, 345, 250, 22), 1, 2, ["", ""],
                 saved_object_attributes={"autostart": 1, "defer": 0, "watch": 0, "node": "", "npm": ""})
    s_v_node = P.obj("s hoa.view", 20, 385, 79, outs=0)
    for a_, b_ in ((tb_play, m_play), (r_play, m_play), (tb_stop, m_stop), (r_stop, m_stop),
                   (m_play, node), (m_stop, node), (node, s_v_node)):
        P.connect(a_, 0, b_, 0)

    # 1c  keyboard, calibration and manual controls
    key = P.obj("key", 20, 430, 40, ins=0, outs=4, otypes=["int", "int", "int", "int"])
    sel = P.obj("sel 32", 20, 465, 50, ins=2, outs=2, otypes=["bang", ""])
    m_tap = P.msg("tap", 20, 500)
    tb_cal = P.textbutton("Calibrate front", (90, 430, 130, 26), (684, 296, 132, 26), size=12.0)
    m_cal = P.msg("calibrate", 90, 500)
    lm_spread = P.obj("loadmess set 30", 240, 430, 110)
    lm_reverb = P.obj("loadmess set 0.2", 410, 430, 110)
    lm_energy = P.obj("loadmess set 0.6", 580, 430, 110)
    s_spread = P.slider((240, 465, 150, 18), (770, 396, 212, 16), 360)
    s_reverb = P.slider((410, 465, 150, 18), (770, 418, 212, 16), 0.8)
    s_energy = P.slider((580, 465, 150, 18), (770, 440, 212, 16), 1.0)
    p_spread = P.obj("prepend manual_spread", 240, 500, 150)
    p_reverb = P.obj("prepend manual_reverb", 410, 500, 150)
    p_energy = P.obj("prepend manual_energy", 580, 500, 150)
    s_g_ui = P.obj("s hoa.gesture", 20, 545, 107, outs=0)
    P.connect(key, 0, sel, 0)
    P.connect(sel, 0, m_tap, 0)
    P.connect(tb_cal, 0, m_cal, 0)
    for lm, sl, pp in ((lm_spread, s_spread, p_spread), (lm_reverb, s_reverb, p_reverb), (lm_energy, s_energy, p_energy)):
        P.connect(lm, 0, sl, 0)
        P.connect(sl, 0, pp, 0)
    for src in (m_tap, m_cal, p_spread, p_reverb, p_energy):
        P.connect(src, 0, s_g_ui, 0)

    # 1d  conductor view (jsui): shows the state, mouse drag = left hand
    r_view = P.obj("r hoa.view", 760, 72, 86)
    view = P.box("jsui", None, (760, 100, 640, 470), 1, 1, [""], pres=(16, 64, 640, 470),
                 filename="conductor_view.js", border=0, parameter_enable=0)
    s_g_view = P.obj("s hoa.gesture", 760, 590, 107, outs=0)
    P.connect(r_view, 0, view, 0)
    P.connect(view, 0, s_g_view, 0)

    # ---------------- 2 mapping ----------------
    P.comment("2 · BIMANUAL MAPPING  right = ictus, energy, motion  ·  left = azimuth, elevation, spread  ·  torso = reverb",
              20, 615, 900, 20, color=ACCENT, bold=True)
    r_g = P.obj("r hoa.gesture", X, 645, 107)
    mapping = P.obj("js gesture_mapping.js", X, 680, 600, ins=1, outs=4,
                    saved_object_attributes={"filename": "gesture_mapping.js", "parameter_enable": 0})
    mo = [X + 9.5 + k * (600 - 19) / 3 for k in range(4)]            # mapping outlet x positions
    s_v_map = P.obj("s hoa.view", mo[3] - 9.5, 725, 79, outs=0)
    P.connect(r_g, 0, mapping, 0)
    P.connect(mapping, 3, s_v_map, 0)

    # ---------------- 3 score + ensemble ----------------
    P.comment("3 · SCORE + ENSEMBLE  each ictus plays the next chord;\nenergy shapes the accent and brightness",
              600, 800, 420, 34, color=ACCENT, bold=True)
    lb = P.obj("loadbang", 200, 722, 70, outs=1, otypes=["bang"])
    m_reset = P.msg("reset", 200, 752)
    chorale = P.obj("js chorale_score.js", X, 800, 130, ins=1, outs=3,
                    saved_object_attributes={"filename": "chorale_score.js", "parameter_enable": 0})
    env = P.obj("line~", X + 55.5, 840, 50, ins=2, outs=2, otypes=["signal", "bang"])
    s_v_score = P.obj("s hoa.view", X + 111, 840, 79, outs=0)
    ens = P.gen(gen_ensemble(), 1, 4, X, 890, 190)
    P.comment("gen~ ensemble: 4 voices, polyBLEP saws + SVF low-pass", 600, 890, 400, 20, color=DIM)
    P.connect(lb, 0, m_reset, 0)
    P.connect(m_reset, 0, chorale, 0)
    P.connect(mapping, 0, chorale, 0)
    P.connect(chorale, 0, ens, 0)
    P.connect(chorale, 1, env, 0)
    P.connect(chorale, 2, s_v_score, 0)
    P.connect(env, 0, ens, 0)
    P.connect(mapping, 2, ens, 0, mid=(mo[2], 875, X + 9.5, 875))           # energy -> brightness

    # ---------------- 4 encoder ----------------
    P.comment("4 · HOA ENCODER  ambiX order 3 (ACN/SN3D, 16 ch) + 16-line FDN isotropic diffuse field",
              660, 950, 620, 20, color=ACCENT, bold=True)
    enc = P.gen(gen_encoder(), 4, 32, X, 950, 480)
    for k in range(4):
        P.connect(ens, k, enc, k)
    P.connect(mapping, 1, enc, 0, mid=(mo[1], 712, 145, 712, 145, 935, X + 9.5, 935))   # direction, width, reverb

    # ---------------- 5 record ambiX + decoder ----------------
    step = (480 - 19) / 31                                             # encoder outlet spacing
    sf16 = P.obj("sfrecord~ 16", X, 1010, 19 + 15 * step, ins=16, outs=1, otypes=["signal"])
    dec = P.gen(gen_decoder(), 16, 2, X + 16 * step, 1045, 19 + 15 * step)   # one row lower: no overlap with sf16
    for k in range(16):
        P.connect(enc, k, sf16, k)
        P.connect(enc, 16 + k, dec, k)
    P.comment("16-ch ambiX recording (decode later on\nany loudspeaker array, e.g. IEM Plug-in Suite)",
              X, 1040, 230, 34, color=DIM, size=11.0)
    P.comment("5 · BINAURAL DECODER  26-point Lebedev virtual array (max-rE) → spherical-head ITD + head shadow",
              660, 1047, 640, 20, color=ACCENT, bold=True)

    # ---------------- 6 output ----------------
    dx = X + 16 * step                                                 # decoder left edge
    dw = 19 + 15 * step
    P.comment("6 · OUTPUT  recordings are taken before the monitor volume", 740, 1080, 420, 20, color=ACCENT, bold=True)
    clip_l = P.obj("clip~ -1. 1.", dx, 1105, 90, ins=3, outs=1, otypes=["signal"])
    clip_r = P.obj("clip~ -1. 1.", dx + dw - 19, 1105, 90, ins=3, outs=1, otypes=["signal"])
    P.connect(dec, 0, clip_l, 0)
    P.connect(dec, 1, clip_r, 0)
    sf2 = P.obj("sfrecord~ 2", dx, 1155, dw, ins=2, outs=1, otypes=["signal"])
    P.connect(clip_l, 0, sf2, 0)
    P.connect(clip_r, 0, sf2, 1)
    r_vol = P.obj("r hoa.vol", 740, 1110, 79)
    lm_vol = P.obj("loadmess 0.6", 840, 1110, 90)
    vol = P.slider((740, 1140, 140, 18), (738, 128, 196, 16), 1.0)
    sq = P.obj("expr $f1*$f1", 740, 1170, 90)
    m_ramp = P.msg("$1 40", 740, 1200)
    vline = P.obj("line~", 740, 1230, 50, ins=2, outs=2, otypes=["signal", "bang"])
    mul_l = P.obj("*~ 0.", X, 1275, 50, ins=2, outs=1, otypes=["signal"])
    mul_r = P.obj("*~ 0.", 700, 1275, 50, ins=2, outs=1, otypes=["signal"])
    for a_, b_ in ((r_vol, vol), (lm_vol, vol), (vol, sq), (sq, m_ramp), (m_ramp, vline)):
        P.connect(a_, 0, b_, 0)
    P.connect(vline, 0, mul_l, 1)
    P.connect(vline, 0, mul_r, 1)
    P.connect(clip_l, 0, mul_l, 0)
    P.connect(clip_r, 0, mul_r, 0)
    dac = P.box("ezdac~", None, (400, 1325, 45, 45), 2, 0, pres=(684, 96, 45, 45))
    meter_l = P.box("meter~", None, (300, 1325, 12, 60), 1, 1, ["float"], pres=(958, 92, 10, 64))
    meter_r = P.box("meter~", None, (540, 1325, 12, 60), 1, 1, ["float"], pres=(972, 92, 10, 64))
    P.connect(mul_l, 0, dac, 0)
    P.connect(mul_r, 0, dac, 1)
    P.connect(mul_l, 0, meter_l, 0)
    P.connect(mul_r, 0, meter_r, 0)

    # ---------------- record switch (left gutter) ----------------
    r_rec = P.obj("r hoa.rec", 20, 860, 79)
    rec_t = P.box("toggle", None, (20, 895, 24, 24), 1, 1, ["int"], pres=(684, 500, 26, 26),
                  bgcolor=[0.07, 0.08, 0.10, 1.0], checkedcolor=[0.95, 0.30, 0.30, 1.0], parameter_enable=0)
    recorder = P.obj("js recorder.js", 20, 960, 114, ins=1, outs=3,
                     saved_object_attributes={"filename": "recorder.js", "parameter_enable": 0})
    s_v_rec = P.obj("s hoa.view", 20, 1010, 79, outs=0)
    P.connect(r_rec, 0, rec_t, 0)
    P.connect(rec_t, 0, recorder, 0)
    P.connect(recorder, 0, sf2, 0, mid=(29.5, 990, 10, 990, 10, 1140, dx + 9.5, 1140))
    P.connect(recorder, 1, sf16, 0)
    P.connect(recorder, 2, s_v_rec, 0)

    # ---------------- presentation labels ----------------
    P.comment("1  LISTEN", 1900, 100, 200, 20, pres=(684, 70, 200, 20), color=ACCENT, bold=True)
    P.comment("Click to turn audio on.\nUse headphones (binaural).", 1900, 145, 200, 34,
              pres=(738, 90, 210, 34), size=11.5)
    P.comment("monitor volume", 1900, 190, 200, 20, pres=(738, 146, 200, 20), size=10.5, color=DIM)
    P.comment("2  CONDUCT", 1900, 235, 200, 20, pres=(684, 190, 200, 20), color=ACCENT, bold=True)
    P.comment("Simulated IMUs (baton, left wrist, torso) send OSC\nto port 8000 — the same messages the ESP32 will send.",
              1900, 280, 300, 34, pres=(684, 246, 304, 34), size=11.0, color=DIM)
    P.comment("With real sensors: face the\naudience side, press once.", 1900, 325, 200, 34,
              pres=(824, 294, 166, 34), size=11.0, color=DIM)
    P.comment("3  PLAY IT YOURSELF", 1900, 370, 200, 20, pres=(684, 350, 220, 20), color=ACCENT, bold=True)
    P.comment("Drag in the circle = left hand.   SPACE = baton beat.", 1900, 415, 320, 20,
              pres=(684, 371, 304, 20), size=11.5)
    P.comment("width", 1900, 460, 80, 20, pres=(684, 394, 80, 20), size=11.0, color=DIM)
    P.comment("reverb", 1900, 505, 80, 20, pres=(684, 416, 80, 20), size=11.0, color=DIM)
    P.comment("beat energy", 1900, 550, 80, 20, pres=(684, 438, 84, 20), size=11.0, color=DIM)
    P.comment("4  RECORD", 1900, 595, 200, 20, pres=(684, 480, 200, 20), color=ACCENT, bold=True)
    P.comment("binaural WAV + 16-ch ambiX  →  recordings/", 1900, 640, 300, 20,
              pres=(718, 503, 270, 20), size=11.5)
    P.comment("OSC in:  /conductor/right/acc   /conductor/right/gyro   /conductor/left/euler   /conductor/torso/euler   "
              "·   HOA: ambiX O3 → 26 virtual speakers → spherical-head binaural (ITD + head shadow)",
              1900, 685, 900, 20, pres=(16, 546, 978, 20), size=10.5, color=DIM)

    patcher = {
        "fileversion": 1, "appversion": APPVERSION, "classnamespace": "box",
        "rect": [60.0, 60.0, 1010.0, 600.0], "openinpresentation": 1,
        "bgcolor": BG, "editing_bgcolor": BG, "default_fontsize": 12.0, "gridsize": [15.0, 15.0],
        "autosave": 0, "boxes": P.boxes, "lines": P.lines,
        "description": "Bimanual conducting interface -> 3rd-order Ambisonics -> binaural (demo)",
    }
    return {"patcher": patcher}


if __name__ == "__main__":
    os.makedirs(os.path.join(OUT_DIR, "recordings"), exist_ok=True)
    d = build()
    out = os.path.join(OUT_DIR, "conducting_hoa_demo.maxpat")
    with open(out, "w", encoding="utf-8") as fh:
        json.dump(d, fh, indent=1, ensure_ascii=False)
    for name, fn in (("ensemble", gen_ensemble), ("encoder", gen_encoder), ("decoder", gen_decoder)):
        code = fn()
        with open(os.path.join(os.path.dirname(__file__), f"gen_{name}.genexpr"), "w") as fh:
            fh.write(code)
        print(f"{name:9s}: {code.count(chr(10))} lines")
    print("wrote", out, os.path.getsize(out), "bytes;", len(d["patcher"]["boxes"]), "boxes,", len(d["patcher"]["lines"]), "lines")
