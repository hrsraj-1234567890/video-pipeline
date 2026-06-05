# Aesthetic System — RAFTAAR Trailer v3

A single visual language across all 15 beats. Every Kling prompt and Remotion overlay draws from this document. If a beat diverges from the system, the divergence must be explicitly justified in the beat doc.

---

## 1. The grade arc — a day in the institution

The 120-second film maps to **one full institutional day**. Color grade rides this arc continuously — no jump cuts in time-of-day. This is the most important continuity rule in the film.

| Beats | Time-of-day | Color grade label | Hex anchors |
|:---:|---|---|---|
| 01 | **Dawn** | "First Light" | bg `#0E1B33` shadows · `#F0B24A` light · `#FFFFFF` ≤2% specular |
| 02 | **Early morning** | "Crisp Khaki" | bg `#1B2A47` · light `#F4C76B` · uniform `#7B6034` |
| 03 | **Morning** | "Honey Glass" | bg `#2A3A56` · light `#F8D78A` · screen-glow `#5BA8FF` 30% |
| 04 | **Brand reveal** | "Sovereign Navy" | bg `#0B1A33` solid · gold `#D4AF37` · accent `#E97412` (controlled saffron) |
| 05 | **Mid-morning** | "Desk Warmth" | bg `#2F3F5A` · task-light `#FFCE85` · UI-glow `#5BA8FF` 40% |
| 06 | **Late morning** | "Document Honey" | bg `#3A4A66` · paper `#F4E3B8` · ink `#1A2440` |
| 07 | **Midday** | "Clarity White" | bg `#465B7A` · diffuse light `#FFF6E2` · linkage-thread `#E97412` glow |
| 08 | **Early afternoon** | "Strategy Steel" | bg `#3A4A66` · cool light `#E8EEFA` · saffron accent `#E97412` |
| 09 | **Afternoon** | "Bridge Gold" | bg `#2D3D58` · transition gold `#D4AF37` · saffron pulse `#E97412` |
| 10 | **Late afternoon** | "Stamp Field" | bg `#0B1A33` · paper-grain · 7 stamps in muted tricolour |
| 11 | **Golden hour** | "Indian Soil" | bg `#3A2D1F` warm earth · saffron `#E97412` · gold `#D4AF37` · ground-line `#5C3F23` |
| 12 | **Late golden hour** | "Counter Warmth" | bg `#4A3526` · sunset-glow `#F8A04E` · skin tones lifted |
| 13 | **Dusk** | "Home Lamp" | bg `#1A1A2E` · lamp `#FFB870` · framed-photo glow `#FFC890` |
| 14 | **Night-vision-blue** | "Bharat Pulse" | bg `#070D1F` · saffron pulse `#E97412` · white-green pulse `#FFFFFF`/`#1A6B3E` |
| 15 | **Pre-dawn** | "Sovereign Close" | bg `#0B1A33` · gold `#D4AF37` · tagline white `#F4F0E0` |

**Transition rules**:
- Beats 01→02→03 share dawn-to-morning continuity (warm rise).
- Beat 04 is a brand-island — hard cut into Sovereign Navy, lingers, hard cut back out.
- Beats 05→06→07 share midday continuity (clarity arc).
- Beats 08→09 share afternoon continuity (strategy arc).
- Beat 10 is a stamp-island — paper-grain background, soft cross-fade in/out.
- Beats 11→12 share golden hour continuity (warmth arc).
- Beats 13→14 transition dusk-to-night.
- Beat 15 returns to Sovereign Navy from Beat 04 — closes the loop.

**Never**:
- Sudden time-of-day jumps within a beat
- Cold blue institutional palette (depressed, dated)
- Hospital-fluorescent green
- Colonial yellow-and-olive interior

---

## 2. Lens & camera language

**Lens vocabulary** (Kling prompt fragments to use):

| Beat type | Lens | Camera move |
|---|---|---|
| Establishing (01, 04, 11, 14) | "wide cinematic 24mm full-frame look" | Slow push-in (15–25% over 8s) |
| Officer mid-shot (02, 08, 13) | "50mm cinematic, shallow depth of field, f/2.0 character feel" | Static or slow lateral dolly |
| UI/document close (05, 06) | "60mm macro-close, tight depth of field" | Slow zoom or static |
| Action mid-shot (07, 09, 12) | "35mm cinematic, balanced perspective" | Subtle hand-held character — minimal float, no shake |
| Brand/stamp (04, 10, 15) | "centred frontal, no parallax" | Static |

**Camera grammar — banlist**:
- No whip-pans
- No drone helicopter sweeps (we are not Mahindra ads)
- No anamorphic flares (too cinematic-cliché)
- No shutter-drag motion blur on action
- No POV cameras (they break the institutional gravity)
- No first-person handheld
- Avoid "vlog" energy entirely

**Frame rate**: 24 fps for Kling output. The trailer assembles at 24 fps. If a Kling clip returns at 30/60, conform via FFmpeg before composite.

---

## 3. Color palette — master swatches

The film uses a **restricted palette** so that the tricolour accents read instantly when they appear.

| Role | Name | Hex | Where |
|---|---|---|---|
| Primary background | Sovereign Navy | `#0B1A33` | Beats 04, 10, 14, 15 + brand frames |
| Primary background (warm) | Earth Khaki | `#3A2D1F` | Golden-hour beats (11, 12) |
| Primary background (cool) | Steel Slate | `#2F3F5A` | Office mid-shots (05–08) |
| Primary accent | Sovereign Gold | `#D4AF37` | Brand close, stamps, key UI |
| Secondary accent | Controlled Saffron | `#E97412` | Tricolour reference, pulse highlights |
| Tertiary accent | Republic White | `#F4F0E0` | Type only — never paint surfaces |
| Tertiary accent | Forest Green | `#1A6B3E` | Tricolour reference, used ≤2× total |
| Uniform khaki | Khaki Warm | `#7B6034` | Officer uniform — anchor swatch |
| Skin lift | Honey Skin Range | `#D4A074` to `#A87242` | Skin tones — keep warm, never grey |

**Tricolour discipline**: saffron/white/green together appears **only twice** in the entire film — Beat 14 (map pulses) and Beat 15 (close micro-line under logo). Anywhere else, only *one* of the three appears as accent. This restraint makes the dual appearance hit.

**Khaki discipline**: the uniform khaki tone `#7B6034` must read consistent across all beats. Adjust grade so that khaki never shifts into olive (banned, reads colonial) or greenish (banned, reads sickly).

---

## 4. Typography — three faces, no more

| Use | Face | Weight | Tracking |
|---|---|---|---|
| Brand wordmark "RAFTAAR" | Custom or Tiro Bangla / Tiro Devanagari Hindi paired | Bold | -10 (tight, monumental) |
| English on-screen text | **Inter** (or **GT Walsheim**, fallback **DM Sans**) | Regular for body, Medium for labels, Bold sparingly | +5 base, +25 for caps |
| Devanagari on-screen text | **Tiro Devanagari Hindi** (paired with Inter for Roman) | Regular | default |

**Rules**:
- All-caps used **only** for: locked phrases ("FIELD-FIRST. POLICE-APPROVED."), Beat 10 stamps, the Beat 15 wordmark.
- Lowercase used for: VO captions (sentence case).
- Section names ("BNS § 103") in **monospace** (`JetBrains Mono` or `IBM Plex Mono`) at 92% size of surrounding text — feels legal, technical, court-credible.
- Never use Comic Sans, Roboto Slab, Lobster, or any decorative type. The film is sovereign; the type is restrained.
- Devanagari and Roman never share a single word. If we say "Raftaar", it's Roman. If we say "रफ़्तार", it's Devanagari. Side-by-side lockup uses both with a vertical hairline divider.

**Wordmark lockup** (Beat 04 reveal + Beat 15 close):

```
रफ़्तार │ RAFTAAR
       │
       │ AI Suite for Indian Police
       │ Investigation · Intelligence · Copilot
```

Devanagari on the left, vertical hairline divider, Roman on the right. Tagline below the Roman. Sovereign Navy background, Sovereign Gold for the wordmark, Republic White for the tagline.

---

## 5. Overlay design (Remotion layer)

Each live-action Kling clip gets a Remotion overlay composited on top. The overlay carries: captions, UI cards, data callouts, stamps, annotations.

**Overlay style matrix** (per beat — finalised):

| Beat | Style | Coverage | Notes |
|:---:|---|---|---|
| 01 | Bold typography | Light | "RAFTAAR" hint emerges in last 0.5s only |
| 02 | Bold typography | Light | "The officer who took the oath" caption lower-third |
| 03 | Bold typography + annotation | Light | "An oath kept, every shift" |
| 04 | Bold typography full | **Heavy** | Brand reveal — full-frame lockup |
| 05 | Feature card + monospace BNS section | Medium | "BNS § 103 · confidence 0.94" + Copilot ⚡ chip |
| 06 | Pipeline annotation + form glyphs | Medium-heavy | FIR → Chargesheet pipe arrow with stop-points |
| 07 | Data callout + linkage graph | Medium-heavy | Cluster reveal with node count "21 cases · 1 pattern" |
| 08 | Feature card + annotation pointer | Medium | "Hypothesis-stage workspace" callout |
| 09 | Feature card → full-frame UI takeover | **Heavy** | RI→RIA promotion modal |
| 10 | Stamps grid | **Heavy** | 7 Indian-Act stamps |
| 11 | Bold typography + map glyph | Medium | "ON INDIAN SOIL" caps + India outline |
| 12 | Annotation pointer | Light | "FIR delivered · 12 minutes" small tag |
| 13 | Bold typography lower-third | Light | "An oath kept, every shift" call-back |
| 14 | Bharat map + pulse markers | **Heavy** | Animated district pulses |
| 15 | Brand lockup full + CTA | **Heavy** | Final brand stamp |

**Overlay grammar — global**:
- Captions sit lower-third, bottom-padding 80px (1280×720) / 120px (1920×1080).
- UI cards inset right, top-right or middle-right, never bottom (avoids caption clash).
- Annotation pointers use 1px Sovereign Gold lines, never red, never thick.
- All overlays use the same fade curve: 250ms ease-in, 500ms hold, 250ms ease-out at slot boundaries.
- No overlay enters in the first 500ms of a beat — let the live action establish.
- No overlay survives more than 6 seconds of an 8-second beat — the visual must breathe.

---

## 6. Motion language

**On-screen motion vocabulary** (Remotion overlay animations):

| Motion | Use | Curve | Duration |
|---|---|---|---|
| Soft emergence | Captions, callouts, ⚡ chips | `easeInOutCubic` | 250ms |
| Stamp damp | Beat 10 stamps | `easeOutBack` 1.2 overshoot | 320ms |
| Linkage bloom | Beat 07 graph | `easeOutExpo` staggered 80ms per node | 1.6s |
| Pulse | Tricolour pulse, map ripple | `easeInOutSine` looped 2× | 1.2s/loop |
| Pipeline travel | Beat 06 arrow | `linear` | 1.4s |
| Modal takeover | Beat 09 RI→RIA | `easeOutQuart` slide-up | 600ms |
| Wordmark settle | Beat 04, Beat 15 | `easeOutQuint` from scale 0.92 → 1.0 | 800ms |

**Live-action motion** (inside Kling prompts):
- Default: slow camera push-in (15–25% zoom over 8s).
- Officer movement: deliberate. *No quick gestures*. Hand on tablet → 2s deliberate descent → screen-tap is the single beat-payoff motion.
- Document/UI scroll on-screen-within-frame: avoid (we composite UI as overlay, not as part of the live action).

---

## 7. Sound aesthetic (cross-ref → `09_music_sound_design.md`)

Two stems:
1. **Music bed** — restrained orchestral with **tabla pulse** underpinning. Tempo 84–92 BPM. Dignified, never urgent.
2. **VO** — `hitesh` Sarvam voice, pitch -0.2, pace 0.95. Continuous mode.

**No** synth pads. **No** EDM drops. **No** breakbeats. **No** dramatic risers between beats.

Beat-boundary stingers: a single soft tabla strike `dhin` at every 4th beat boundary (between Beats 04→05, 08→09, 12→13). All other beat transitions are crossfades.

---

## 8. The "immersive ~2 mins movie" test

Before approving any beat, ask:
- Does this frame look like it could appear in a Republic Day documentary?
- Would a serving DGP hold their breath here, or click away?
- Is the eye drawn to *one* thing in this frame, not two?
- Does the next beat *answer a question this beat raised*?

If any answer is no, re-author the beat.

---

## 9. Continuity locks (cross-ref → `08_continuity_rules.md`)

- Character A (IO) consistent face/uniform across Beats 02, 04, 06, 07, 13.
- Character B (SP) consistent face/uniform across Beats 08, 09, 14.
- The "command room" set is the **same room** across Beats 01, 03, 04 (the cap-on-desk room) and Beat 13 (returns to a home variant). Mark it once at SEED.
- The "office" set is the **same room** across Beats 05, 06, 07, 08, 09 (the work room). One window, one terminal cluster, one wall reference.
- The "thana counter" set is its own location (Beat 12 only).
- The tricolour flag appears in soft focus in 6 beats minimum (01, 02, 03, 04, 13, 15). Always in the same compositional position when reused.
