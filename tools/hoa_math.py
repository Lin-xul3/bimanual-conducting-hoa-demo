"""HOA / binaural design math for the conducting demo (pure Python, no numpy).

Conventions: ambiX = ACN channel order + SN3D normalisation.
Coordinates: x = front, y = left, z = up. Azimuth counter-clockwise (positive = left).
"""
import math, cmath, random

ORDER = 3
NCH = (ORDER + 1) ** 2
ACN_N = [0] + [1] * 3 + [2] * 5 + [3] * 7  # order n of each ACN channel

S3 = math.sqrt(3.0)
C9 = math.sqrt(5.0 / 8.0)
C10 = math.sqrt(15.0)
C11 = math.sqrt(3.0 / 8.0)
C14 = math.sqrt(15.0) / 2.0
C8 = S3 / 2.0


def sh3(x, y, z):
    """Real SN3D spherical harmonics up to order 3, ACN order, Cartesian form."""
    return [
        1.0,
        y, z, x,
        S3 * x * y, S3 * y * z, 0.5 * (3 * z * z - 1), S3 * x * z, C8 * (x * x - y * y),
        C9 * y * (3 * x * x - y * y), C10 * x * y * z, C11 * y * (5 * z * z - 1),
        0.5 * z * (5 * z * z - 3), C11 * x * (5 * z * z - 1), C14 * z * (x * x - y * y),
        C9 * x * (x * x - 3 * y * y),
    ]


def sph2cart(az_deg, el_deg):
    a, e = math.radians(az_deg), math.radians(el_deg)
    return (math.cos(e) * math.cos(a), math.cos(e) * math.sin(a), math.sin(e))


def legendre(n, t):
    return [1.0, t, 0.5 * (3 * t * t - 1), 0.5 * (5 * t ** 3 - 3 * t)][n]


# ---------------- Lebedev 26-point rule (exact to degree 7) ----------------
def lebedev26():
    pts = []
    for i in range(3):
        for s in (1, -1):
            v = [0.0, 0.0, 0.0]; v[i] = s; pts.append((tuple(v), 1.0 / 21.0))
    r = 1 / math.sqrt(2)
    for (i, j) in ((0, 1), (0, 2), (1, 2)):
        for si in (1, -1):
            for sj in (1, -1):
                v = [0.0, 0.0, 0.0]; v[i] = si * r; v[j] = sj * r; pts.append((tuple(v), 4.0 / 105.0))
    c = 1 / math.sqrt(3)
    for sx in (1, -1):
        for sy in (1, -1):
            for sz in (1, -1):
                pts.append(((sx * c, sy * c, sz * c), 9.0 / 280.0))
    return pts


SPEAKERS = lebedev26()


def max_re_weights(order=ORDER):
    t = math.cos(math.radians(137.9 / (order + 1.51)))
    return [legendre(n, t) for n in range(order + 1)]


MAXRE = max_re_weights()


def decoder_matrix(weights):
    """Quadrature (sampling) decoder: g_s = w_s * sum_k (2n+1) a_n Y_k(s) B_k."""
    D = []
    for (p, w) in SPEAKERS:
        Y = sh3(*p)
        D.append([w * (2 * ACN_N[k] + 1) * weights[ACN_N[k]] * Y[k] for k in range(NCH)])
    return D


# ---------------- Spherical-head binaural model (Brown & Duda 1998) ----------------
HEAD_A = 0.0875      # head radius (m)
SOUND_C = 343.0      # speed of sound (m/s)
OMEGA0 = SOUND_C / HEAD_A
ALPHA_MIN, THETA_MIN = 0.1, math.radians(150.0)


def ear_params(p, ear):
    """Delay (s) and head-shadow alpha for a direction p and ear (+1 left, -1 right)."""
    cos_t = max(-1.0, min(1.0, p[1] * ear))      # angle between source and ear axis
    th = math.acos(cos_t)
    if th < math.pi / 2:
        tau = -(HEAD_A / SOUND_C) * math.cos(th)
    else:
        tau = (HEAD_A / SOUND_C) * (th - math.pi / 2)
    tau += HEAD_A / SOUND_C                          # make all delays >= 0
    alpha = (1 + ALPHA_MIN / 2) + (1 - ALPHA_MIN / 2) * math.cos(th / THETA_MIN * math.pi)
    return tau, alpha


def shelf_gain_db(p):
    """Crude pinna/torso colouration: brighter above, duller behind."""
    x, y, z = p
    return 2.5 * z - 4.0 * max(0.0, -x)


SHELF_FC = 3000.0


def head_shadow_resp(alpha, f):
    w = 2 * math.pi * f
    return (1 + 1j * alpha * w / (2 * OMEGA0)) / (1 + 1j * w / (2 * OMEGA0))


def shelf_resp(gdb, f):
    G = 10 ** (gdb / 20)
    lp = 1 / (1 + 1j * f / SHELF_FC)
    return 1 + (G - 1) * (1 - lp)


XOVER = 1500.0   # interaural delay is applied below this frequency only (high band time-aligned)


def binaural_response(src, f, weights=MAXRE):
    """Frequency response of the implemented renderer (same structure as the decoder gen~ code)."""
    D = decoder_matrix(weights)
    B = sh3(*src)
    tau0 = HEAD_A / SOUND_C
    lp = 1 / (1 + 1j * f / XOVER)
    w = 2 * math.pi * f
    out = []
    for ear in (1, -1):
        acc = 0j
        for s, (p, _) in enumerate(SPEAKERS):
            g = sum(D[s][k] * B[k] for k in range(NCH))
            tau, alpha = ear_params(p, ear)
            band = lp * cmath.exp(-1j * w * tau) + (1 - lp) * cmath.exp(-1j * w * tau0)
            acc += g * band * head_shadow_resp(alpha, f) * shelf_resp(shelf_gain_db(p), f)
        out.append(acc)
    return out  # [left, right]


# ---------------- Diffuse field: 16-line Hadamard FDN -> 16 ambiX channels ----------------
# Each of the 16 mutually decorrelated FDN outputs feeds one ambiX channel directly, scaled by the
# SN3D diffuse-field weight 1/sqrt(2n+1). An isotropic diffuse field has the SN3D channel covariance
# E[B_k B_l] = delta_kl / (2n+1) (times the pressure power), so equal-power uncorrelated lines with these
# weights reproduce it exactly at every order.
FDN_LEN = [0.0293, 0.0317, 0.0343, 0.0371, 0.0403, 0.0437, 0.0473, 0.0511,
           0.0553, 0.0599, 0.0649, 0.0703, 0.0761, 0.0827, 0.0893, 0.0971]   # s, staggered 29-97 ms
FDN_RT60 = 2.2          # s
FDN_DAMP_HZ = 4500.0    # one-pole damping inside the loop
FDN_SIGN = [1 if j % 2 == 0 else -1 for j in range(16)]                      # alternating injection
DIFFUSE_W = [1 / math.sqrt(2 * ACN_N[k] + 1) for k in range(NCH)]
WET_GAIN = 0.80         # calibrated by calibrate_wet_gain(): same W-channel reverb power as the v1 design

# v1 design (8 lines, each encoded from a cube vertex), kept only for comparison and calibration.
V1_FDN_LEN = [0.0311, 0.0373, 0.0419, 0.0477, 0.0533, 0.0599, 0.0671, 0.0737]
V1_FDN_SIGN = [1, -1, 1, -1, -1, 1, -1, 1]
V1_WET_GAIN = 0.3


def hadamard(n):
    """Sylvester Hadamard matrix (n a power of 2), entries +-1."""
    H = [[1]]
    while len(H) < n:
        H = [r + r for r in H] + [r + [-v for v in r] for r in H]
    return H


def cube_dirs():
    c = 1 / math.sqrt(3)
    return [(sx * c, sy * c, sz * c) for sx in (1, -1) for sy in (1, -1) for sz in (1, -1)]


def fdn_gains(lengths, rt60=FDN_RT60):
    return [10 ** (-3 * L / rt60) for L in lengths]


def _fwht(v):
    v = list(v)
    h = 1
    while h < len(v):
        for i in range(0, len(v), 2 * h):
            for j in range(i, i + h):
                a, b = v[j], v[j + h]
                v[j], v[j + h] = a + b, a - b
        h *= 2
    return v


def simulate_fdn(lengths, signs, sr=22050, seconds=2.5, lowpass_in_hz=None):
    """Response of the gen~ FDN (same structure, integer delays) to an impulse at rin.
    Returns the damped line outputs dn_j[t] (what the encoder sends to the ambiX channels)."""
    n = len(lengths)
    D = [max(1, round(L * sr)) for L in lengths]
    g = fdn_gains(lengths)
    kd = 1 - math.exp(-2 * math.pi * FDN_DAMP_HZ / sr)
    cin = 1 - math.exp(-2 * math.pi * lowpass_in_hz / sr) if lowpass_in_hz else None
    scale = 1 / math.sqrt(n)
    bufs = [[0.0] * d for d in D]
    idx = [0] * n
    dmp = [0.0] * n
    N = int(seconds * sr)
    out = [[0.0] * N for _ in range(n)]
    lp = 0.0
    for t in range(N):
        x = 1.0 if t == 0 else 0.0
        if cin:                                    # optional programme-like (low-passed) input
            lp += (x - lp) * cin
            x = lp
        dn = [0.0] * n
        for j in range(n):
            v = dmp[j] + (bufs[j][idx[j]] - dmp[j]) * kd
            dmp[j] = v
            dn[j] = v
            out[j][t] = v
        mx = _fwht(dn)
        for j in range(n):
            bufs[j][idx[j]] = x * signs[j] + g[j] * mx[j] * scale
            idx[j] = idx[j] + 1 if idx[j] + 1 < D[j] else 0
    return out


def calibrate_wet_gain(lowpass_in_hz=None):
    """WET_GAIN giving the same W (omni) reverb energy as the v1 design (v1: W = 0.3 * sum of 8 lines)."""
    v1 = simulate_fdn(V1_FDN_LEN, V1_FDN_SIGN, lowpass_in_hz=lowpass_in_hz)
    v2 = simulate_fdn(FDN_LEN, FDN_SIGN, lowpass_in_hz=lowpass_in_hz)
    w1 = sum((V1_WET_GAIN * sum(col)) ** 2 for col in zip(*v1))
    w2 = sum(v * v for v in v2[0])                 # ACN 0 <- line 1, weight 1
    return math.sqrt(w1 / w2), v2               # w1 already contains V1_WET_GAIN**2


def diffuse_isotropy_report():
    """Expected per-channel energy of each design, relative to ACN 0, vs the isotropic target 1/(2n+1)."""
    target = [sum(w * sh3(*p)[k] ** 2 for p, w in SPEAKERS) for k in range(NCH)]   # exact (Lebedev)
    v2 = [DIFFUSE_W[k] ** 2 for k in range(NCH)]                                    # equal-power lines
    cubes = [sh3(*p) for p in cube_dirs()]
    v1 = [sum(c[k] ** 2 for c in cubes) / len(cubes) for k in range(NCH)]
    return target, v2, v1


# ---------------- checks ----------------
def run_checks():
    rnd = random.Random(1)

    def rand_dir():
        while True:
            v = [rnd.uniform(-1, 1) for _ in range(3)]
            n = math.sqrt(sum(c * c for c in v))
            if 0.1 < n <= 1:
                return tuple(c / n for c in v)

    # 1. addition theorem for SN3D: sum_m Y_nm(a) Y_nm(b) = P_n(a.b)
    err = 0.0
    for _ in range(200):
        a, b = rand_dir(), rand_dir()
        Ya, Yb = sh3(*a), sh3(*b)
        t = sum(i * j for i, j in zip(a, b))
        for n in range(ORDER + 1):
            s = sum(Ya[k] * Yb[k] for k in range(NCH) if ACN_N[k] == n)
            err = max(err, abs(s - legendre(n, t)))
    print(f"addition theorem max error      : {err:.2e}")
    assert err < 1e-12

    # 2. Lebedev orthogonality: sum w Y_k Y_l = delta_kl / (2n+1)
    err = 0.0
    for k in range(NCH):
        for l in range(NCH):
            s = sum(w * sh3(*p)[k] * sh3(*p)[l] for p, w in SPEAKERS)
            ref = (1.0 / (2 * ACN_N[k] + 1)) if k == l else 0.0
            err = max(err, abs(s - ref))
    print(f"Lebedev-26 orthogonality error  : {err:.2e}")
    assert err < 1e-12

    # 3. basic decoder re-encodes exactly; gains sum to 1 (max-rE too)
    Dbasic = decoder_matrix([1.0] * 4)
    Dre = decoder_matrix(MAXRE)
    err = 0.0; sum_err = 0.0
    for _ in range(50):
        src = rand_dir(); B = sh3(*src)
        g = [sum(Dbasic[s][k] * B[k] for k in range(NCH)) for s in range(len(SPEAKERS))]
        re = [sum(g[s] * sh3(*SPEAKERS[s][0])[k] for s in range(len(SPEAKERS))) for k in range(NCH)]
        err = max(err, max(abs(r - b) for r, b in zip(re, B)))
        g2 = [sum(Dre[s][k] * B[k] for k in range(NCH)) for s in range(len(SPEAKERS))]
        sum_err = max(sum_err, abs(sum(g2) - 1))
    print(f"re-encoding error (basic)       : {err:.2e}")
    print(f"sum of gains - 1 (max-rE)       : {sum_err:.2e}")
    assert err < 1e-12 and sum_err < 1e-12

    # 4. energy vector of max-rE decoding points at the source
    for az in (0, 45, 90, 180):
        src = sph2cart(az, 0); B = sh3(*src)
        g = [sum(Dre[s][k] * B[k] for k in range(NCH)) for s in range(len(SPEAKERS))]
        E = sum(gi * gi for gi in g)
        rE = [sum(g[s] ** 2 * SPEAKERS[s][0][i] for s in range(len(SPEAKERS))) / E for i in range(3)]
        mag = math.sqrt(sum(c * c for c in rE)); ang = math.degrees(math.atan2(rE[1], rE[0]))
        print(f"  rE  src az {az:4d}: |rE|={mag:.3f} dir={ang:7.1f}")

    # 5. binaural model: ILD / ITD sanity
    print("  binaural (ILD dB at 500 Hz / 4 kHz, IPD-ITD us at 500 Hz):")
    for az, el in ((0, 0), (45, 0), (90, 0), (135, 0), (180, 0), (-90, 0), (0, 45)):
        src = sph2cart(az, el)
        row = []
        for f in (500.0, 4000.0):
            L, R = binaural_response(src, f)
            row.append(20 * math.log10(abs(L) / abs(R)))
        L, R = binaural_response(src, 500.0)
        itd = -(cmath.phase(L) - cmath.phase(R)) / (2 * math.pi * 500.0) * 1e6
        Lh, Rh = binaural_response(src, 4000.0)
        print(f"    az {az:4d} el {el:3d}: ILD500 {row[0]:6.2f}  ILD4k {row[1]:6.2f}  ITD {itd:7.1f} us"
              f"  |L|4k {20*math.log10(abs(Lh)):6.2f} dB")

    # 6. 3rd-order diffuse-field isotropy of the reverb (energy per ACN channel / ACN 0 = 1/(2n+1))
    target, v2, v1 = diffuse_isotropy_report()
    err = max(abs(v2[k] - 1.0 / (2 * ACN_N[k] + 1)) for k in range(NCH))
    err_t = max(abs(target[k] - 1.0 / (2 * ACN_N[k] + 1)) for k in range(NCH))
    print(f"diffuse field: 16-line weights vs 1/(2n+1) max error {err:.2e} (Lebedev target {err_t:.2e})")
    assert err < 1e-15 and err_t < 1e-12
    print("  ACN :" + "".join(f"{k:6d}" for k in range(NCH)))
    print("  1/(2n+1):" .ljust(7) + "".join(f"{1/(2*ACN_N[k]+1):6.3f}" for k in range(NCH)))
    print("  16-line:" .ljust(7) + "".join(f"{v:6.3f}" for v in v2))
    print("  v1 cube:" .ljust(7) + "".join(f"{v:6.3f}" for v in v1))
    holes = [k for k in range(NCH) if v1[k] < 1e-12]
    worst = max(range(NCH), key=lambda k: v1[k] * (2 * ACN_N[k] + 1))
    print(f"  v1 cube design: zero energy in ACN {holes}; ACN {worst} at "
          f"{v1[worst] * (2 * ACN_N[worst] + 1):.2f}x the isotropic value")

    # 7. simulated FDN: lines decorrelated and of equal energy, so the weights above hold in practice
    print("  simulating the gen~ FDNs (pure Python, a few seconds) ...")
    wet, lines = calibrate_wet_gain()
    wet_lp, _ = calibrate_wet_gain(lowpass_in_hz=1000.0)
    energies = [sum(v * v for v in l) for l in lines]
    mean_e = sum(energies) / len(energies)
    spread = [10 * math.log10(e / mean_e) for e in energies]
    norms = [math.sqrt(e) for e in energies]
    rho = max(abs(sum(a * b for a, b in zip(lines[i], lines[j]))) / (norms[i] * norms[j])
              for i in range(len(lines)) for j in range(i + 1, len(lines)))
    ch = [energies[k] * DIFFUSE_W[k] ** 2 / energies[0] for k in range(NCH)]
    dev = max(abs(10 * math.log10(ch[k] * (2 * ACN_N[k] + 1))) for k in range(NCH))
    print(f"  line energy spread {min(spread):+.2f} .. {max(spread):+.2f} dB; max |zero-lag correlation| {rho:.3f}")
    print(f"  simulated channel energy vs 1/(2n+1): max deviation {dev:.2f} dB")
    print(f"  WET_GAIN for equal W reverb power: {wet:.3f} (white input), {wet_lp:.3f} (1 kHz low-passed input);"
          f" used {WET_GAIN}")
    assert abs(20 * math.log10(WET_GAIN / wet_lp)) < 0.5, "WET_GAIN out of calibration"


if __name__ == "__main__":
    print("max-rE weights:", [round(w, 4) for w in MAXRE])
    run_checks()
