# Bimanual Conducting → Higher-Order Ambisonics → Binaural (Max demo)

A working prototype of the system in my PhD research proposal *Gesture-Controlled Spatial Audio for Live Performance*:
a conductor's two hands play **different roles**. The baton hand controls **time and energy**, and the free hand plus the torso control **space**.

- **Right hand (baton):** each detected **ictus** plays the next chord of a four-voice chorale. The **peak acceleration** sets the accent (dynamics), and continuous **motion** sets the brightness. When the baton stops, the choir releases, as after a conductor's cut-off.
- **Left hand:** where it points (**yaw / pitch**) sets the ensemble's **azimuth / elevation**. Opening the palm (**roll**) sets its **width**, from a narrow image to full envelopment.
- **Torso:** leaning back increases the **diffuse (reverberant) field**.

Sound is encoded to **3rd-order Ambisonics** (ambiX: ACN / SN3D, 16 channels) and rendered **binaurally for headphones**. Every take can also be saved as a 16-channel ambiX file, which can later be decoded on any loudspeaker array.

![Presentation mode during the climax: full envelopment](assets/interface_climax.png)

**Listen (headphones):** [`assets/demo_take_binaural.m4a`](assets/demo_take_binaural.m4a). This is the 60-second scripted take, recorded straight from the patch.

## Run it

1. Open `conducting_hoa_demo.maxpat` in **Max 9** (Max 8.5+ should also work). Only built-in objects are used: `gen~`, `js`/`jsui` and Node for Max. **No external packages.**
2. Click the speaker icon to turn audio on. **Use headphones.**
3. Click **▶ Play the 60-second demo**. A simulator sends the same OSC messages the wearable IMUs will send.
4. Or play it yourself: **drag in the circle** to move the ensemble (left hand), press **SPACE** to beat (baton), and use the *width / reverb / beat energy* sliders.
5. Click the **record** toggle to save `recordings/<time>_binaural.wav` and `recordings/<time>_ambiX_O3_ACN_SN3D.wav`.

## Signal flow

```
 IMUs (ESP32, planned) ─┐
 simulator.js (Node) ───┼─ OSC/UDP :8000 ─► gesture_mapping.js ─┬─► chorale_score.js ─► line~ ─┐
 mouse + SPACE ─────────┘                    (bimanual mapping)   │                              │
                                                                  ├─► gen~ ensemble  ◄───────────┘  4 voices (S A T B)
                                                                  │        │
                                                                  └─► gen~ HOA encoder (O3, 16 ch) + 16-line FDN isotropic diffuse field
                                                                           │
                                                   ┌───────────────────────┴───────────────┐
                                          gen~ binaural decoder                    sfrecord~ 16 (ambiX)
                                    (26 virtual speakers + head model)
                                                   │
                                     ezdac~ (headphones) + sfrecord~ 2
```

| File | Role |
|---|---|
| `conducting_hoa_demo.maxpat` | Main patch (opens in presentation mode). Contains the three `gen~` DSP blocks. |
| `gesture_mapping.js` | Bimanual mapping: ictus detection, energy, tempo; direction, width, reverb; calibration. |
| `chorale_score.js` | Beat-stepped score: one chord per ictus (an original 8-bar progression; edit `SCORE` to conduct other music). |
| `conductor_view.js` | `jsui` display: top view of the listener, voices, width, beats, tempo, sensor status. |
| `simulator.js` | Node for Max script: a scripted 60-second conducting performance sent as OSC (stands in for the IMUs). |
| `recorder.js` | One switch records the binaural WAV and the 16-ch ambiX WAV of the same take. |
| `tools/` | `hoa_math.py` (numerical checks of the HOA and binaural maths) and `build_patch.py` (generates the patch and its decoder coefficients). |

## OSC protocol (shared by the simulator and the planned hardware)

| Address | Arguments | Meaning |
|---|---|---|
| `/conductor/right/acc` | `ax ay az` (m/s², gravity removed) | baton hand, linear acceleration, ~100 Hz |
| `/conductor/right/gyro` | `gx gy gz` (deg/s) | baton hand, angular rate (received; reserved for articulation features) |
| `/conductor/left/euler` | `yaw pitch roll` (deg) | free-hand orientation |
| `/conductor/torso/euler` | `yaw pitch roll` (deg) | torso orientation |
| `/conductor/cue` | `reset` / `end` | restart the score |
| `/demo/dsp`, `/demo/record` | `0/1` | remote control (scripted sessions, listening tests) |
| `/demo/play`, `/demo/stop`, `/demo/volume` | –, –, `0..1` | remote control |

## DSP details

- **Ictus detection:** |a| is first smoothed by a one-pole low-pass (coefficient 0.55, about 13 Hz at the 100 Hz sensor rate). An ictus is a local maximum of the smoothed signal above an adaptive threshold (45% of the recent peak mean, at least 4 m/s²), outside a refractory window of half the inter-onset interval. The beat's energy is read from the raw peak, so smoothing does not change the dynamics calibration. Tempo is an exponentially smoothed inter-onset interval.
- **Ensemble (`gen~`):** each voice is two detuned band-limited saws (polyBLEP) into a 2-pole TPT state-variable low-pass, with slight vibrato and a 25 ms glide.
- **Encoder (`gen~`):** real SN3D spherical harmonics up to order 3 in Cartesian form. Voice directions are smoothed as **unit vectors**, so there are no jumps at ±180°. Voices sit at `azimuth + offset × width` (S, A, T, B from left to right). The diffuse field is a **16-line Hadamard feedback delay network** (16×16 Hadamard × 0.25, delays 29–97 ms, 4.5 kHz damping, RT60 ≈ 2.2 s, alternating-sign injection). Its 16 decorrelated outputs feed the 16 SN3D/ACN channels **directly**, each weighted by the diffuse-field factor 1/√(2n+1). This reproduces the channel covariance of an isotropic diffuse field at every order up to 3. An earlier 8-line design encoded each line from a cube vertex, which left ACN 6, 8 and 14 empty and over-weighted ACN 10 by 3.9×. The wet gain (0.80) is calibrated to give the same omni (W) reverb energy as that earlier design.
- **Binaural decoder (`gen~`):** a max-rE quadrature decoder onto a **26-point Lebedev grid**, which is exact for order 3. Each virtual speaker then goes through a **spherical-head model** (Brown & Duda, 1998): an interaural delay below 1.5 kHz (time-aligned above, to avoid comb filtering), a first-order head-shadow filter per ear, and a gentle direction-dependent shelf.
- **Checks** (`python3 tools/hoa_math.py`):
  - SH addition theorem error < 1e-15.
  - Lebedev orthogonality error < 1e-15.
  - Basic-decoder re-encoding is exact.
  - Max-rE |r_E| = 0.88 in the right direction.
  - Modelled ITD ≈ 666 µs and ILD ≈ 12 dB at 4 kHz for a source at 90°.
  - Diffuse-field isotropy: the expected energy of every ambiX channel, relative to ACN 0, equals 1/(2n+1) exactly. In a simulation of the gen~ FDN the lines stay within 1.4 dB of each other and are decorrelated (max zero-lag correlation 0.05).

## Verified behaviour (60-second scripted take)

This is an **end-to-end pipeline integration check on synthetic trajectories**. It shows that the simulated sensor data travels correctly through mapping, encoding, decoding and recording. It is **not** a measure of how accurately real conducting gestures are recognised. The recorded files were analysed offline, and direction was estimated from the first-order intensity vector of the ambiX file.

| Time | Gesture | Measured |
|---|---|---|
| 0–14 s | piano, front, palm closed | direction ≈ 0°, focused (‖r‖ ≈ 0.99) |
| 16–26 s | crescendo, left hand to the left | direction +21° → +89°, binaural ILD up to +4.0 dB |
| 28–40 s | palm opens, lean back | diffuse (‖r‖ ≈ 0.05–0.25), ring rotates behind the listener |
| 42–48 s | palm closes on the right | direction −90° → −30°, ILD down to −4.6 dB |
| 50–58 s | back to front, cut-off | ≈ 0°, release to silence |

All 64 of 64 simulated beats were detected, and tempo followed 72 → 84 → 58 bpm. An offline replay of the same frames shows that the pre-smoothing adds at most one frame (10 ms) of detection delay. The level rises about 13 dB from piano to forte. Peak level is −4.2 dBFS (no clipping). CPU use is about 8% (Apple Silicon, 44.1 kHz).

## Limitations and next steps

- The binaural renderer is a **parametric spherical head**. It has no pinna cues, so elevation and front/back cues are weak. For perceptual studies, decode the recorded ambiX (or the live 16 channels through `vst~`) with measured HRTFs, e.g. the IEM *BinauralDecoder* (MagLS).
- The gestures are **simulated**. Next: an ESP32 + 9-axis IMU firmware that sends the same OSC messages, then a check against optical motion capture.
- The ictus detector is a simple peak picker. Learned or adaptive mapping from real conducting data is a planned extension.
- Glass-to-ear latency has not been measured yet; the proposal plans a loopback impulse measurement.
- The first-order 1.5 kHz band split (ITD below, time-aligned above) causes a phase-cancellation notch near 1 kHz at the far ear for lateral sources. Formal listening tests will use measured HRTFs with MagLS instead.
- The mapping runs in a `[js]` object on Max's main (low-priority) thread. For the latency measurements and the hardware stage, ictus detection will move off the main thread to reduce timing jitter.

## Reference

Brown, C. P., & Duda, R. O. (1998). A structural model for binaural sound synthesis. *IEEE Transactions on Speech and Audio Processing*, 6(5), 476–488.
Zotter, F., & Frank, M. (2019). *Ambisonics: A Practical 3D Audio Theory*. Springer Open.

---
Linsen Xu · M.Phil. Music and Media Technologies, Trinity College Dublin · Released under the [MIT License](LICENSE)
