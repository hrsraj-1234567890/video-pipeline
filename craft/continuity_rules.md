# Continuity Rules — RAFTAAR Trailer v3

The film is *one experience*, not 15 separate clips. Continuity is the discipline that makes 15 Kling shots feel like one Republic-Day documentary. Every rule below has been violated in the v2 PhQ draft; v3 closes each gap.

---

## 1. Character locks

### Character A — The IO (Investigating Officer / Sub-Inspector)

- **Appears in**: Beats 02, 04 (cameo possible, optional), 05, 06, 07, 13. **Five primary appearances.**
- **SEED beat**: Beat 02 (text-to-video). The Kling output for Beat 02 is the canonical IO reference.
- **Reference extraction** (after Beat 02 generation):
  ```bash
  ffmpeg -y -ss 5.5 -i working/clips/beat_02.mp4 \
      -frames:v 1 working/assets/character_locks/IO_PRIMARY_reference.png
  ```
  At t=5.5s the IO is mid-shot, facing three-quarter-camera, full uniform visible. This is the reference frame.
- **Re-use**: all subsequent IO beats (05, 06, 07, 13) are generated as Kling image-to-video with `IO_PRIMARY_reference.png` attached.
- **Verification per beat**: visual diff against reference. If face / uniform / posture drifts noticeably, regenerate that beat.
- **Drift-tolerance**: skin tone within 5% Lab delta-E; uniform colour within 3% delta-E; no insignia changes; no significant age-shift.

### Character B — The SP (Senior officer / IPS-cadre)

- **Appears in**: Beats 08, 09 (hand only), 14 (profile). **Three appearances.**
- **SEED beat**: Beat 08 (text-to-video). The Kling output for Beat 08 is the canonical SP reference.
- **Reference extraction** (after Beat 08 generation):
  ```bash
  ffmpeg -y -ss 4.0 -i working/clips/beat_08.mp4 \
      -frames:v 1 working/assets/character_locks/SP_PRIMARY_reference.png
  ```
  At t=4.0s the SP is mid-step toward the wall display, three-quarter angle, full face visible.
- **Re-use**: Beats 09 (hand) and 14 (profile) use SP reference. Beat 09 in particular is hand-only — the reference helps Kling match cuff insignia + skin tone.
- **Hand-only consistency note**: Beat 09 is delicate. If Kling produces a hand that doesn't visually match the SP's reference (skin tone, cuff insignia), regenerate. Acceptable drift: composition variation only.

### Character C — The Operator (Constable / Head Constable)

- **Appears in**: Beat 12 only. **One appearance.**
- **Generation type**: text-to-video (no chain needed).
- **No reference extraction needed.**

### Character continuity matrix — verification checklist

| Beat | Character | Generation type | Reference attached | Drift acceptable? |
|:---:|:---:|---|:---:|---|
| 01 | none | t2v SEED | n/a | n/a |
| 02 | IO | t2v SEED | n/a (creates ref) | n/a (anchor) |
| 03 | none (hands+cap+tablet) | t2v | n/a (close, no face) | n/a |
| 04 | none (pure graphic) | n/a (Remotion only) | n/a | n/a |
| 05 | IO | i2v | IO_PRIMARY_reference.png | within drift-tolerance |
| 06 | IO | i2v | IO_PRIMARY_reference.png | within drift-tolerance |
| 07 | IO | i2v | IO_PRIMARY_reference.png | within drift-tolerance |
| 08 | SP | t2v SEED | n/a (creates ref) | n/a (anchor) |
| 09 | SP hand | i2v | SP_PRIMARY_reference.png | hand visual match |
| 10 | none (pure graphic) | n/a (Remotion only) | n/a | n/a |
| 11 | none (environmental) | t2v | n/a | n/a |
| 12 | Constable + family | t2v | n/a | n/a |
| 13 | IO | i2v | IO_PRIMARY_reference.png | within drift-tolerance |
| 14 | SP profile | i2v (2s segment) | SP_PRIMARY_reference.png | profile angle match |
| 15 | none (pure graphic) | n/a (Remotion only) | n/a | n/a |

**SEED order** (must generate in this order so references exist before chained beats):
1. Beat 02 (creates IO_PRIMARY_reference.png)
2. Beat 08 (creates SP_PRIMARY_reference.png)
3. Beat 01, 03, 11, 12 (independent t2v — any order)
4. Beat 05, 06, 07, 13 (i2v with IO ref)
5. Beat 09, 14 (i2v with SP ref)
6. Beat 04, 10, 15 (pure Remotion — any time)

---

## 2. Setting locks

### Set A — "The command room" (officer's private desk space)

- **Used in**: Beats 01, 03, 04 (background continuity if live-action plate used; ignore if pure graphic), 13 (home-variant).
- **Defining features**: polished dark-walnut desk, a single tablet device, a tricolour flag on a brass pole in soft-focus background, an Ashoka emblem plaque suggestion.
- **Home variant (Beat 13)**: same desk material, but with a single warm brass desk-lamp + a framed swearing-in photograph on the wall. The continuity is in the *desk* — the home is recognised as the same officer's space.

### Set B — "The office" (operational work room)

- **Used in**: Beats 05, 06, 07.
- **Defining features**: brushed-metal lamp providing warm task light, a window on the upper-left streaming morning/midday light, the tricolour flag in deep soft focus, modern Indian institutional architecture (brushed metal, glass partitions, polished concrete or wood floor).
- **Variation across beats**: Beat 05 is desk-level close. Beat 06 is over-shoulder. Beat 07 is in front of a wall-mounted display in a slightly larger room (the cross-case wall). The eye reads them as the same office, with the officer moving through it.

### Set C — "The strategy room" (SP-altitude space)

- **Used in**: Beats 08, 09 (implicit — the click occurs at the strategy desk).
- **Defining features**: deeper steel-tone walls, brushed-metal desk furniture, a tall window on the right with afternoon light, a wall-mounted display + a desk terminal, low sansevieria plant.
- **Differentiation from Set B**: more decorated, more senior. The viewer reads it as one rung up.

### Set D — "The thana counter"

- **Used in**: Beat 12 only.
- **Defining features**: brushed-steel and dark-walnut counter, foyer-style space with windows on the right (golden-hour light), a tricolour flag in deep soft focus, an Ashoka emblem plaque on the wall behind the duty officer.

### Set E — "The sovereignty room"

- **Used in**: Beat 11 only.
- **Defining features**: dedicated server-rack alcove, a tricolour flag on a brass pole, tall golden-hour windows on the right.

### Set continuity check

When watching beat-pairs in sequence, the room should *read as continuous* even if the exact angle changes:
- Beat 01 → Beat 03: same desk, same flag position
- Beat 05 → Beat 06 → Beat 07: same office, different positions
- Beat 08 → Beat 09: same strategy room, from wide to close
- Beat 13: home variant of Set A — different room but same desk material + the cap returns

---

## 3. Prop locks

### The peaked police cap

- **Appears in**: Beats 01 (on desk), 02 (under officer's arm), 03 (close on badge), 13 (on home-desk).
- **Continuity**: same cap material, same badge (Ashoka emblem), same khaki band. Kling tends to vary peaked-cap badges between generations — if a beat returns a noticeably different badge, regenerate or compositionally crop the badge out of frame.

### The tablet device

- **Appears in**: Beats 01 (on desk), 03 (under tilt), 05 (on desk, officer taps), 06 (on desk, officer gestures).
- **Continuity**: same 12-inch tablet form-factor, same bezel colour, screen always treated as composite area (UI overlaid in post). Never let Kling generate readable UI on the tablet — that breaks composite hygiene.

### The tricolour flag

- **Appears in**: Beats 01, 02, 03, 04 (optional, if live plate used), 07 (right side), 08 (deep soft focus left), 11 (left side), 12 (deep soft focus), 13 (implied, optional), 15 (final close, implied via stripe).
- **Continuity**: always vertical on a brass pole, always in soft focus (never sharp), always in the same compositional position when reused within the same set.
- **Tricolour discipline reminder**: the *flag* is a flag; the *full tricolour band* (saffron/white/green together as a horizontal stripe) appears only at Beats 14 and 15.

### The Ashoka emblem plaque

- **Appears in**: Beats 02 (corridor), 08 (strategy-room wall), 12 (counter wall), 15 (implied institutional close).
- **Continuity**: same softly-lit metallic plaque, never an Indian flag stand-in. The plaque represents the State's authority.

### The framed swearing-in photograph

- **Appears in**: Beat 13 only.
- **Continuity**: this is a one-time emotional payoff. The photograph composition should *echo* Beat 02's IO arrival posture if possible (the officer young, in dress uniform). If Kling can't match exactly, accept the closest soft-focus result — the viewer doesn't read it for detail.

---

## 4. Grade transitions

The film has **14 cross-fade points** and **1 hard cut** (Beat 04 in + Beat 04 out are both hard cuts — they create the brand-island).

| Transition | Type | Duration | Curve |
|---|---|:---:|---|
| Beat 01 → 02 | Cross-fade | 250ms | easeInOutCubic |
| Beat 02 → 03 | Cross-fade | 250ms | easeInOutCubic |
| Beat 03 → 04 | **Hard cut** | 0ms | — |
| Beat 04 → 05 | **Hard cut** | 0ms | — (stinger: soft tabla `dhin`) |
| Beat 05 → 06 | Cross-fade | 250ms | easeInOutCubic |
| Beat 06 → 07 | Cross-fade | 250ms | easeInOutCubic |
| Beat 07 → 08 | Cross-fade | 350ms | easeInOutCubic (slight slowdown for rank shift) |
| Beat 08 → 09 | Cross-fade | 250ms | easeInOutCubic (stinger: soft tabla `dhin`) |
| Beat 09 → 10 | Cross-fade | 350ms | easeInOutCubic (slight slowdown into sovereignty act) |
| Beat 10 → 11 | Cross-fade | 250ms | easeInOutCubic |
| Beat 11 → 12 | Cross-fade | 350ms | easeInOutCubic (warmer-into-warmer, breathe) |
| Beat 12 → 13 | Cross-fade | 350ms | easeInOutCubic (stinger: soft tabla `dhin`) |
| Beat 13 → 14 | Cross-fade | 350ms | easeInOutCubic (dusk to night) |
| Beat 14 → 15 | Cross-fade | 250ms | easeInOutCubic |
| Beat 15 → end | Hold then fade-to-Sovereign-Navy | last 500ms of frame | linear |

**FFmpeg implementation**: in `build_trailer.py`, the concat step is replaced with `xfade` filter for the cross-fade points and `concat` filter for the hard cuts.

---

## 5. Locked-phrase placement table (canonical reference)

| Phrase | Beat | VO | Overlay | Caption | Notes |
|---|:---:|:---:|:---:|:---:|---|
| **"Sovereign"** (#1) | 04 | ✓ | ✓ (implicit in brand caption) | — | First instance |
| **"Sovereign"** (#2) | 15 | ✓ | ✓ (closing sub-line) | — | Second instance — locks the loop |
| **"hypothesis-stage workspace"** | 08 | ✓ | ✓ (feature card) | — | Single instance |
| **"On Indian soil"** | 11 | ✓ | ✓ (ALL CAPS lower-third) | — | Single instance |
| **"Field-first. Police-approved."** | 15 | ✓ | ✓ (ALL CAPS closing line) | — | Single instance |

**Audit step**: after final cut, run a manual transcript review to confirm all five locked-phrase instances are audibly present **and** visually present where the matrix specifies.

---

## 6. Tricolour discipline

Repeat-for-clarity:

- **Full saffron/white/green simultaneously** appears in **two beats only**: Beat 14 (district pulses use all three) + Beat 15 (a 240×4px stripe under the closing line).
- **One-of-three** as an accent is permitted anywhere — Sovereign Gold dominates; Controlled Saffron is used sparingly as a pulse/edge highlight; Forest Green appears only at Beats 14 and 15.
- The **tricolour flag** in soft focus is *not* the same thing as the tricolour band. The flag is a flag in any beat that needs institutional grounding (Beats 01, 02, 03, 11, 12, etc.); the band is a brand element used twice.

---

## 7. Asset re-use directory

After Phase B generation, the project should have this directory structure:

```
working/
├── assets/
│   ├── character_locks/
│   │   ├── IO_PRIMARY_reference.png        # from Beat 02 t=5.5s
│   │   └── SP_PRIMARY_reference.png        # from Beat 08 t=4.0s
│   ├── seeds/
│   │   ├── SEED_01_dawn_desk.png           # from Beat 01 t=4.0s — set continuity anchor
│   │   └── SEED_03_oath_close.png          # from Beat 03 t=5.0s — alternate set reference
│   ├── tricolour_swatch.png                # 3px stripe for Beat 15 (Remotion source)
│   ├── ashoka_emblem_plate.png             # soft-focus reference for set continuity
│   └── tabla_pulse_stinger.wav             # for beat boundaries 04→05, 08→09, 12→13
├── beats/                                   # 15 beat YAMLs
├── clips/                                   # 11 Kling outputs (live-action beats)
├── cache/
│   ├── overlays/                            # 15 Remotion overlay MOVs
│   ├── composited/                          # 11 Kling+overlay composites
│   ├── pure_graphic/                        # 4 Remotion-only beats (04, 10, 14, 15)
│   ├── vo.wav                               # Sarvam continuous output
│   ├── vo_timings.txt                       # per-beat tempo audit
│   └── captions.ass                         # ASS subtitle file
├── manual_queue/                            # Kling prompt copies (paste-ready)
│   └── beat_NN.kling_prompt.md × 11
└── outputs/
    └── trailer_v3_16x9.mp4                  # final 120s deliverable
```

The `assets/` folder is the canonical re-use source. Every chained beat reads from it. If a SEED beat is regenerated, the corresponding reference is re-extracted and **all chained beats are regenerated** to maintain consistency.

---

## 8. Pre-publish continuity audit (15-point check)

Run this before final stitch:

1. ☐ IO face consistent across Beats 02, 05, 06, 07, 13 (visual diff against reference)
2. ☐ SP face consistent across Beats 08, 09 (cuff only), 14 (profile)
3. ☐ Peaked cap consistent across Beats 01, 02, 03, 13
4. ☐ Tablet device consistent across Beats 01, 03, 05, 06
5. ☐ Tricolour flag in same compositional position across re-using beats
6. ☐ Ashoka emblem plaque appears in Beats 02, 08, 12 (set continuity)
7. ☐ Grade transitions match the table above (14 cross-fades + 1 hard-cut pair)
8. ☐ All 5 locked phrases present in correct beats (VO + overlay where specified)
9. ☐ Zero banned phrases anywhere in VO or overlay text
10. ☐ Full tricolour appears only in Beats 14 + 15
11. ☐ ⚡ Copilot chip appears with consistent design across Beats 05, 06, 07, 08, 09
12. ☐ The "An oath kept, every shift" line appears at Beats 03 (VO) and 13 (VO + caption) — emotional rhyme intact
13. ☐ Beat 04 + Beat 15 share identical wordmark lockup (Devanagari + divider + Roman)
14. ☐ No M-numbers (M1–M13) anywhere in overlay text or VO
15. ☐ No place names (Dhanbad, Jharkhand, etc.) anywhere; only "our pilot district"
