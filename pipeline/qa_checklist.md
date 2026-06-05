# QA Checklist — RAFTAAR Trailer v3

Run this checklist in order before publishing. Every item must be checked or explicitly accepted with a written justification. No partial passes.

---

## SECTION A — Phrase audit (automated)

Run before any visual review — catches the disqualifying issues first.

```bash
cd "/Users/Harsh/Documents/Obsidian Vault/Vyomchara/Projects/Raftaar/Video Workflow v3"

# 1. Banned phrases — must return zero matches
grep -riE \
  "off.?the.?books|leaked.database|game.?changer|leveraging AI|\
democratiz|cutting.?edge|next.?generation|world.?class|\
empower officers|disrupt|M[0-9]{1,2}[^a-z]|Dhanbad|Jharkhand|\
Bihar|UP|Delhi|Maharashtra" \
  working/beats/beat_sheet.csv \
  06_voiceover_script.md
# PASS = zero matches

# 2. Locked phrases — must each appear at least once
echo "--- Locked phrase audit ---"
grep -c "Sovereign" 06_voiceover_script.md               # expect ≥ 2
grep -c "hypothesis-stage workspace" 06_voiceover_script.md  # expect ≥ 1
grep -c "On Indian soil" 06_voiceover_script.md          # expect ≥ 1
grep -c "Field-first. Police-approved." 06_voiceover_script.md  # expect ≥ 1

# 3. No module codes in overlays
grep -rE "\bM[1-9]\b|\bM1[0-3]\b" working/beats/*.yaml working/cache/overlays/
# PASS = zero matches

# 4. No place names externally
grep -riE "Dhanbad|Jharkhand|Bokaro|Ranchi|Dumka" \
  working/beats/*.yaml 06_voiceover_script.md
# PASS = zero matches — "our pilot district" only
```

- ☐ A1 Banned phrases: zero matches
- ☐ A2 "Sovereign" ≥ 2 occurrences in VO
- ☐ A3 "hypothesis-stage workspace" ≥ 1 occurrence in VO
- ☐ A4 "On Indian soil" ≥ 1 occurrence in VO
- ☐ A5 "Field-first. Police-approved." ≥ 1 occurrence in VO
- ☐ A6 No M-numbers in any overlay text
- ☐ A7 No place names anywhere

---

## SECTION B — Runtime + technical spec

```bash
# B1 — Runtime
DURATION=$(ffprobe -v error \
  -show_entries format=duration \
  -of default=noprint_wrappers=1:nokey=1 \
  working/outputs/trailer_v3_16x9.mp4)
echo "Duration: $DURATION seconds"
# PASS = 119.95 ≤ DURATION ≤ 120.05

# B2 — Resolution + frame rate
ffprobe -v error \
  -select_streams v:0 \
  -show_entries stream=width,height,r_frame_rate \
  -of default=noprint_wrappers=1 \
  working/outputs/trailer_v3_16x9.mp4
# PASS = width=1280, height=720, r_frame_rate=24/1

# B3 — Video codec
ffprobe -v error \
  -select_streams v:0 \
  -show_entries stream=codec_name \
  -of default=noprint_wrappers=1:nokey=1 \
  working/outputs/trailer_v3_16x9.mp4
# PASS = h264

# B4 — Audio codec + bitrate
ffprobe -v error \
  -select_streams a:0 \
  -show_entries stream=codec_name,bit_rate,sample_rate \
  -of default=noprint_wrappers=1 \
  working/outputs/trailer_v3_16x9.mp4
# PASS = codec_name=aac, sample_rate=48000, bit_rate ≈ 192000

# B5 — Faststart flag (for web streaming)
ffprobe -v trace working/outputs/trailer_v3_16x9.mp4 2>&1 | grep -i "moov"
# PASS = moov atom appears before mdat

# B6 — File size sanity
du -sh working/outputs/trailer_v3_16x9.mp4
# PASS = 20–45 MB (anything outside this range: investigate)

# B7 — No audio clipping
ffmpeg -i working/outputs/trailer_v3_16x9.mp4 \
  -af "volumedetect" -vn -f null /dev/null 2>&1 | grep max_volume
# PASS = max_volume > -3.0 dBFS (i.e., headroom present; if -0.1 or higher, re-mix)

# B8 — Loudness
ffmpeg -i working/outputs/trailer_v3_16x9.mp4 \
  -af loudnorm=print_format=json -f null /dev/null 2>&1 | grep "input_i"
# PASS = input_i between -20.0 and -16.0 LUFS
```

- ☐ B1 Runtime: 119.95–120.05s
- ☐ B2 Resolution: 1280×720 · 24fps
- ☐ B3 Video codec: H.264
- ☐ B4 Audio: AAC · 48kHz · ~192kbps
- ☐ B5 Faststart: moov before mdat
- ☐ B6 File size: 20–45 MB
- ☐ B7 No clipping (max_volume ≤ -1.0 dBFS)
- ☐ B8 Loudness: -20 to -16 LUFS integrated

---

## SECTION C — Watermark check

```bash
# C1 — Kling watermark covered on a narrative beat
ffmpeg -y -ss 36 -i working/outputs/trailer_v3_16x9.mp4 \
  -vf "crop=300:150:900:540" -frames:v 1 /tmp/wm_narrative.png
open /tmp/wm_narrative.png
# PASS = only the branded RAFTAAR mask visible; no Kling watermark

# C2 — Watermark on an early beat
ffmpeg -y -ss 4 -i working/outputs/trailer_v3_16x9.mp4 \
  -vf "crop=300:150:900:540" -frames:v 1 /tmp/wm_beat01.png
open /tmp/wm_beat01.png
# PASS = branded mask only

# C3 — Pure-Remotion beats (04, 10, 14, 15) should have NO watermark at all
for S in 28 76 108 116; do
  ffmpeg -y -ss $S -i working/outputs/trailer_v3_16x9.mp4 \
    -vf "crop=300:150:900:540" -frames:v 1 /tmp/wm_graphic_${S}s.png
done
open /tmp/wm_graphic_*.png
# PASS = no watermark-shaped artefact anywhere in the corner
```

- ☐ C1 Narrative beat corner: branded mask only
- ☐ C2 Beat 01 corner: branded mask only
- ☐ C3 Pure-graphic beats: no watermark artefact

---

## SECTION D — Caption legibility

```bash
# Extract a frame mid-caption for each captioned beat
# Beat 05 at t=37s — "Section in one tap."
ffmpeg -y -ss 37 -i working/outputs/trailer_v3_16x9.mp4 \
  -frames:v 1 /tmp/cap_beat05.png

# Beat 07 at t=53s — "The pattern, surfaced."
ffmpeg -y -ss 53 -i working/outputs/trailer_v3_16x9.mp4 \
  -frames:v 1 /tmp/cap_beat07.png

# Beat 11 at t=83s — "ON INDIAN SOIL" locked phrase
ffmpeg -y -ss 83 -i working/outputs/trailer_v3_16x9.mp4 \
  -frames:v 1 /tmp/cap_beat11.png

# Beat 15 at t=117s — "FIELD-FIRST. POLICE-APPROVED."
ffmpeg -y -ss 117 -i working/outputs/trailer_v3_16x9.mp4 \
  -frames:v 1 /tmp/cap_beat15.png

open /tmp/cap_beat*.png
```

Visual inspection per frame:

- ☐ D1 Caption text reads without eye-strain against the underlying footage
- ☐ D2 Locked phrase "ON INDIAN SOIL" at Beat 11 is large, bold, and instantly legible
- ☐ D3 Locked phrase "FIELD-FIRST. POLICE-APPROVED." at Beat 15 is large, bold, instantly legible
- ☐ D4 No caption text bleeds beyond the safe-area margins (80px padding from edges)
- ☐ D5 No two overlay elements occupy the same screen zone simultaneously
- ☐ D6 Captions in Beats 04, 10, 15 (brand-island beats) are the *only* on-screen text — no extraneous overlays

---

## SECTION E — Visual continuity

Extract one frame per beat at midpoint and review all 15 side-by-side:

```bash
for i in 4 12 20 28 36 44 52 60 68 76 84 92 100 108 116; do
  ffmpeg -y -ss $i -i working/outputs/trailer_v3_16x9.mp4 \
    -frames:v 1 /tmp/v3_check_${i}s.png
done

# Open as a grid if ImageMagick is available:
montage /tmp/v3_check_*.png -geometry 320x180+4+4 /tmp/v3_continuity_grid.png
open /tmp/v3_continuity_grid.png
```

- ☐ E1 IO uniform consistent across Beats 02 (t=12s), 05 (t=36s), 06 (t=44s), 07 (t=52s), 13 (t=100s)
- ☐ E2 SP uniform + insignia consistent across Beats 08 (t=60s), 14 (t=108s)
- ☐ E3 Peaked cap visually matches across Beats 01 (t=4s), 03 (t=20s), 13 (t=100s)
- ☐ E4 Grade arc reads dawn → midday → golden hour → dusk across the 15 frames (no out-of-order light tone)
- ☐ E5 Beats 04, 10, 15 all share Sovereign Navy `#0B1A33` background (visually same tone)
- ☐ E6 ⚡ Copilot chip appears with consistent design at Beats 05, 06, 07, 08, 09
- ☐ E7 Tricolour flag in soft focus is compositionally consistent across Beats 01, 02, 03, 11, 12
- ☐ E8 No colonial-era set dressing visible in any beat (no teak, ceiling fans, institutional-green walls, wooden shutters)
- ☐ E9 Full tricolour (saffron + white + green simultaneously) appears only in Beats 14 and 15

---

## SECTION F — Police-pride constraint audit

Subjective visual review — watch the full 120s, stopping at each beat where a human face is visible.

Officer faces present in: Beats 02, 05, 06, 07, 08, 12, 13, 14.

For each:

- ☐ F1 **No weary expression**: eyes open, gaze level or above horizontal
- ☐ F2 **No slumped shoulders**: upright posture throughout
- ☐ F3 **No head-in-hands or forehead-rubbing** in any frame
- ☐ F4 **No half-face-in-shadow** with sad/melancholic mood (a compositional shadow on a confident face is acceptable; a drama-noir shadow is not)
- ☐ F5 **No frustrated gestures** (no brow furrowed in stress, no clenched jaw)
- ☐ F6 **No colonial-era décor** in any officer scene
- ☐ F7 **Officer gestures are single and decisive** — the taps, the click, the approval gesture each happen once and cleanly
- ☐ F8 **Beat 13 officer** (at home) reads as *satisfied*, not tired — test: show the Beat 13 frame to a neutral reviewer and ask "what is this person feeling?" — accept if they say "content" / "proud" / "satisfied"; reject if they say "tired" / "sad" / "relieved-to-be-done"

---

## SECTION G — VO quality

Listen to the full VO audio track in isolation (mute music for this pass):

```bash
ffmpeg -y -i working/cache/vo.wav -af "loudnorm" -acodec pcm_s16le /tmp/vo_check.wav
# Play working/cache/vo.wav directly in your audio player
```

- ☐ G1 All 15 locked phrases audibly intelligible at full music-ducked level (-8 dB under VO)
- ☐ G2 No beat's VO is cut off before completion
- ☐ G3 No inter-beat join sounds robotic (continuous mode should sound like a flowing read — if a join sounds mechanical, edit the corresponding VO line's punctuation to add a natural sentence-bridge)
- ☐ G4 "hypothesis-stage workspace" is pronounced clearly, not rushed
- ☐ G5 "Field-first. Police-approved." lands with a slight pause between the two clauses (verify in `working/cache/vo_timings.txt` that Beat 15 tempo ≤ 0.98×)
- ☐ G6 BNS / BNSS / BSA are delivered as letter-by-letter (not as words "bins" / "bness")
- ☐ G7 No beat is at tempo > 1.10× (check `working/cache/vo_timings.txt` — every line should show tempo ≤ 1.10)

---

## SECTION H — Music & sound

Listen to the full final mix at reference listening level:

- ☐ H1 Music bed is audible throughout but never overwhelms the VO
- ☐ H2 Tabla pulse is present from the first beat (can be very subtle at Beat 01 — just present)
- ☐ H3 Three tabla stingers land correctly at t=0:32.0, 1:04.0, 1:36.0
- ☐ H4 Beat 09 click (t=1:06.5) is the loudest single sound event and reads as decisive
- ☐ H5 Music fades to silence by t=2:00.0 (no tail)
- ☐ H6 No SFX is louder than the VO at any moment
- ☐ H7 The ambient layers (office hum, room tone) are not distracting — they add depth, not noise
- ☐ H8 Listen with headphones — no phasing artefacts on the stereo mix

---

## SECTION I — Senior-officer review pass

Before publishing, a single trusted reviewer at SP-grade or DIG-grade (or equivalent institutional authority) watches the full film blind. This is the only non-automated gate that cannot be replaced by a script.

Reviewer rubric — 6 questions:

| # | Question | Pass criterion |
|:---:|---|---|
| I1 | "Did this feel institutional — like something a government body or serious defence company would produce?" | Yes |
| I2 | "Did this feel sovereign and Indian — not imported, not startup-flavoured?" | Yes |
| I3 | "Did you see yourself (or your colleagues) in the protagonist?" | Yes |
| I4 | "At the end, did you want to know more or make contact?" | Yes |
| I5 | "Was there any phrase, image, or moment that felt off-tone, condescending, or embarrassing?" | None (text feedback accepted; action items raised) |
| I6 | "Was there any visual that broke the modern-institutional setting — anything that looked colonial, chaotic, or foreign?" | None (text feedback accepted; action items raised) |

- ☐ I1 Institutional: Yes
- ☐ I2 Sovereign and Indian: Yes
- ☐ I3 Identification with protagonist: Yes
- ☐ I4 Conversion intent at end: Yes
- ☐ I5 Off-tone moments: None (or actions closed)
- ☐ I6 Aesthetic breaks: None (or actions closed)

---

## SECTION J — Pre-publish final steps

- ☐ J1 Record final SHA-256: `shasum -a 256 working/outputs/trailer_v3_16x9.mp4 > working/.state/final_hash.txt`
- ☐ J2 Confirm `vyomchara.com/raftaar` URL is live and loads within 800ms
- ☐ J3 Landing page passes: single form (≤ 4 fields), hero video present, no pop-ups
- ☐ J4 LinkedIn upload test: upload as native video (not YouTube link), confirm captions burned in (we do not rely on LinkedIn auto-captions)
- ☐ J5 Email delivery test: attach MP4, send to self, confirm file opens in macOS QuickTime + Windows Media Player without re-encoding
- ☐ J6 Archive to `../Video Workflow v3/working/outputs/` and a backup location (Vyomchara drive / iCloud)
- ☐ J7 Update `00_README.md` status line: "Status: Published — YYYY-MM-DD"

---

## Summary score

Pass rate must be **100%** on Sections A, B, C, D, F, G, H before publishing.
Section I (senior-officer review) must be **4/4 Yes** on I1–I4; I5/I6 text feedback actioned.
Section E and J are operational — all boxes checked, no subjective threshold.

Any section with an open ☐ = do not publish. Fix the root cause, re-run the affected section.

---

## Common failure modes & fixes

| Failure | Root cause | Fix |
|---|---|---|
| Runtime ≠ 120.00s | A beat is 7.97s (Kling sometimes returns this) | `ffmpeg -i clip -t 8.000 -c copy fixed_clip.mp4` to trim/pad |
| Face drift across IO chain | i2v seed frame used at the wrong timestamp | Re-extract at t=5.5s from Beat 02, regenerate chained beats |
| Caption bleed beyond safe-area | Remotion component padding wrong | Edit `bottom-padding` in component, re-render overlay, re-composite |
| Tabla stinger lands off-frame | `build_trailer.py` audio offset calculation | Adjust stinger timestamp by ±1 frame (±41ms) |
| VO tempo > 1.10× on a beat | VO line too long | Cut 2–3 words from that beat's VO line in `06_voiceover_script.md`, re-run Sarvam |
| Colonial décor visible | Kling prompt negative list missed | Add explicit negative terms to that beat's prompt, regenerate |
| Senior-officer: "feels like a startup" | VO register too casual / music too upbeat | Re-check VO lines for banned phrases or colloquialisms; check music tempo (should be 84 BPM, not faster) |
| Watermark visible on a beat | Watermark coordinates drifted in new Kling version | Re-locate watermark with `ffmpeg` frame extraction, update mask coordinates |
