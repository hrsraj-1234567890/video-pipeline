# Music & Sound Design — RAFTAAR Trailer v3

The audio is the second character of the film. It must carry the sovereign-institutional register from first frame to last without ever overtaking the visuals or the VO.

---

## 1. Music brief

**One continuous bed across the full 120s.** No cuts. No swaps. The track is composed (or generated and edited) as a single arc that mirrors the 4-act structure.

| Quality | Spec |
|---|---|
| Genre | Restrained orchestral with Indian classical percussive underpinning |
| Tempo | 84 BPM steady (no rubato, no acceleration) |
| Key | D minor or G minor (institutional, sovereign — never major-key bright) |
| Instrumentation | Strings (cello + viola lead, violin atmosphere), low piano arpeggio, **tabla pulse** (always present, never absent), light bass drone, sparse chimes at structural points |
| Dynamic range | -18 LUFS integrated; peaks ≤ -3 dB TP |
| Stems required | (a) full mix, (b) instrumental-without-tabla, (c) tabla-only stem — for separable ducking |

**No** synth pads. **No** EDM-style risers. **No** breakbeats. **No** brass-heavy fanfare (reads "military propaganda" — wrong register). **No** sitar (cliché, reads "yoga retreat").

---

## 2. The four-act musical arc

| Section | Beats | Arc role | Musical character |
|---|---|---|---|
| **Anticipation** | 01–04 | Calm-before-purpose; the office stirs | Sparse strings + tabla `dhin` every 4 bars; piano arpeggio enters at Beat 03 |
| **Mastery** | 05–09 | The work, lit | Tabla settles into a rolling 8th-note pulse; cello carries melody; viola counterpoint at Beat 07; the click at Beat 09 lands on a downbeat |
| **Trust** | 10–12 | Sovereignty + citizen | Strings broaden; tabla softens (lighter strokes); a single tanpura drone enters underneath at Beat 11 |
| **Resolution** | 13–15 | Quiet pride + scale + close | Strings recede to atmospheric; tabla becomes pulse-only (no roll); a final cello-piano duet from Beat 14; closing held chord at Beat 15 |

The arc is non-climactic by design — the film never *swells*. The senior officer audience reads a swell as manipulative. Authority is held flat; the tabla pulse is what carries time.

---

## 3. Suno / Udio prompt template

For first generation pass, use this prompt:

```
Cinematic instrumental score for an Indian institutional documentary.
Slow, dignified, 84 BPM steady. Key: D minor.

Instrumentation:
- Soft solo cello carries melody throughout
- Viola counterpoint enters at 0:48
- Restrained piano arpeggio (low register, mid-octave) at 0:16
- Continuous tabla pulse from 0:00 to 2:00 — soft dhin every 4 beats,
  rolling 8th-note pulse from 0:32 to 1:12, returning to soft pulse
- Bass drone (sustained, very low) throughout
- Tanpura drone enters at 1:20, fades at 1:36
- No melodic instruments beyond cello, viola, piano

Mood: sovereign, dignified, restrained, never urgent, never triumphant.
The score must NEVER swell — hold flat dynamics throughout.

No: synth pads, EDM, breakbeats, brass fanfare, sitar, choir, vocals,
electric guitar, drums beyond tabla, urgent tempo, climactic moments,
dramatic risers, rising crescendo.

Duration: exactly 2:00. Loud at start: no. Reach climax: no. Held final
chord: yes (final 4 seconds).
```

Re-prompt and re-render until the take meets the brief. Plan for 5–10 generation iterations before a usable take.

**Alternative**: commission from a human composer. The brief above is the brief. Budget: ~₹15–25k for a custom institutional track at this register. If used, request stems separately.

---

## 4. Tabla pulse — the time-keeper

The tabla is the film's single most important sonic element. It keeps institutional time without ever raising volume.

Three tabla functions:

### (a) Continuous pulse (00:00 → 2:00)

A soft `dhin` every 4 bars (≈ every 11.4 seconds at 84 BPM) under the strings. Volume: -22 dB. The viewer never consciously hears it but it carries the breath.

### (b) Rolling pulse (00:32 → 1:12 — Act II)

8th-note `dha-dha-dhin-na` pattern at -18 dB during the capability act. This lifts energy without lifting volume. The pulse retreats at Beat 10 (sovereignty act starts).

### (c) Stinger strokes (3 beat-boundary moments)

Single sharp tabla strokes at the three structural transitions:

| Boundary | t (s) | Stroke | Volume | Purpose |
|---|:---:|---|:---:|---|
| Beat 04 → 05 | 0:32.0 | `dhin` (open right-hand) | -16 dB | Marks the brand → capability shift |
| Beat 08 → 09 | 1:04.0 | `dhin-na` (right + left combination) | -14 dB | Marks the click moment |
| Beat 12 → 13 | 1:36.0 | `dhin` (open right-hand) | -16 dB | Marks the citizen-outcome → resolution shift |

These three stingers are the *only* kinetic audio events in the film. Everything else is held.

---

## 5. Ambient SFX per beat

Layered under the music at -28 dB integrated, never foregrounded.

| Beat | Ambient layer | Source | Notes |
|:---:|---|---|---|
| 01 | Distant birdsong (Indian morning), faint air-conditioning hum | foley library | Establishes "dawn institutional" |
| 02 | Footsteps on polished concrete (officer walking), distant office hum | foley library | Footsteps at -22 dB to match the dolly tracking |
| 03 | Soft cap-placement sound (gentle thud), tablet-screen tap (silent default — no sound) | foley | Cap sound only at -24 dB, gentle |
| 04 | Near-silence; only the music | n/a | Brand-island acoustic |
| 05 | Office hum, very faint tablet-tap (the accept-tap) | foley | Tap at -20 dB, single soft "tic" |
| 06 | Office hum continues | foley | No new event sounds |
| 07 | Office hum, faint click of a button (when the officer gestures at the wall display) | foley | Optional, -22 dB |
| 08 | Strategy-room hum (slightly cooler, more spacious), distant traffic | foley | New ambient signature for the rank shift |
| 09 | Sharp mouse-click (only on the live-action click moment t=2.5s of beat) + UI takeover near-silence | foley | Click at -10 dB — the *only* loud event in the film |
| 10 | Near-silence; only the music | n/a | Brand-island acoustic |
| 11 | Server-room hum (warm, low), distant tabla-style ambient room tone | foley | New ambient signature for sovereignty |
| 12 | Warm room tone, faint footsteps, paper-rustle on the FIR copy hand-over | foley | Paper-rustle at -22 dB at t=2.5s |
| 13 | Warm domestic room tone, faint clock-tick (distant), tea-cup placement | foley | Tea-cup placement at -22 dB at t=3.0s |
| 14 | Cool atmospheric night room tone | foley | New ambient for the closing arc |
| 15 | Near-silence; only the music holding | n/a | Brand-island acoustic |

**SFX library notes**: source from a clean royalty-free institutional library (Storyblocks Audio / Soundly). Avoid stock libraries with "Indian ambient" presets (often cliché — chirping crickets, temple bells, etc. — wrong register).

---

## 6. VO ducking

The Sarvam VO sits **above** the music at all times. Ducking discipline:

| State | Music level | VO level | Ambient level |
|---|:---:|:---:|:---:|
| Music-only (Beats 01 t=0-1.5, 11 t=7.5-8) | 0 dB (reference) | — | -28 dB |
| VO active | -8 dB | 0 dB (reference) | -32 dB |
| Stinger-stroke (3 moments) | -3 dB momentarily (300ms) | 0 dB | -28 dB |
| Beat 09 click + UI takeover | -10 dB (350ms duck) | 0 dB | -8 dB (click is the foreground SFX) |
| Final hold (Beat 15 t=7.5-8.0) | 0 dB (slow release) | — | -28 dB |

**Implementation in `build_trailer.py`**: extend the existing audio-mux step to apply per-beat ducking via FFmpeg `volume` filter with timestamp-based automation. Reference: existing `build_trailer.py` muxes VO with +15% gain — add a per-beat sidechain pass before that.

---

## 7. The Beat 09 click — the single kinetic moment

Beat 09 is the film's only audio event that breaks restraint. Design:

- **Live click**: -10 dB sharp mouse-click sound, single sample, ~80ms.
- **Tabla underlay**: a single `dhin-na` (two-stroke) stinger lands at the same t=2.5s of the beat (1:06.5 absolute), -14 dB.
- **Music duck**: -10 dB on the music for 350ms surrounding the click.
- **UI takeover post-click (t=3.0 onward)**: music returns to -8 dB, near-silence ambient (-32 dB), only the soft "settle" sounds of the UI overlay.

The combined effect: the click is the **loudest single moment in the film**, but still soft in absolute terms. The senior officer feels the decisiveness of the click without the film raising its voice.

---

## 8. The closing hold — Beat 15

The final 8 seconds carry a slow musical release:

- Beat 15 t=0.0–5.0: cello + piano duet (the closing duet from Beat 14 continues)
- Beat 15 t=5.0–7.5: the duet fades to a single held cello tone
- Beat 15 t=7.5–8.0: the held tone fades to silence over 500ms

No final tabla stroke. No final chord swell. The film *exhales* at the end.

---

## 9. Audio QA checklist

Before final mux, verify:

1. ☐ No clipping (any sample peak > -0.1 dB TP rejected — re-render)
2. ☐ Integrated loudness: -18 LUFS ± 0.5 LUFS
3. ☐ True peak: ≤ -3 dB TP
4. ☐ VO intelligible at all music levels (subjective listen — every word clear)
5. ☐ Three tabla stingers land on the exact beat-boundary frame (t=0:32.000, 1:04.000, 1:36.000)
6. ☐ Beat 09 click lands at exactly t=1:06.500
7. ☐ No audio dropouts mid-beat
8. ☐ Cross-fade audio transitions match video cross-fade durations (250ms or 350ms — see `08_continuity_rules.md`)
9. ☐ Final fade-to-silence completes by t=2:00.000 (no audio tail beyond runtime)
10. ☐ Locked phrases audibly clear at full music level (no muffling)

---

## 10. Distribution-format audio specs

The 16:9 master is encoded with:

| Property | Value |
|---|---|
| Codec | AAC-LC |
| Bitrate | 192 kbps CBR |
| Sample rate | 48 kHz |
| Channels | Stereo (2.0) |
| Loudness | -18 LUFS integrated |
| Loudness gate | -23 LUFS short-term peak |
| True peak | -3 dB TP max |

These specs satisfy LinkedIn, YouTube, and direct-file distribution. They are stricter than YouTube's default ingest (which normalises to -14 LUFS) — when YouTube re-normalises our -18 LUFS upward by 4 LU, the result remains within broadcast safe levels and the audio reads as restrained rather than loud.
