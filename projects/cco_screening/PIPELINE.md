# Production Pipeline — CCO Screening Video

Project root (canonical): `/Users/Harsh/Documents/Obsidian Vault/Vyomchara/Projects/Raftaar/video_cco_screening/`  
Engine: `/tmp/VideoForge/`  
Output: `outputs/16x9_master.mp4`

---

## Pre-flight

```bash
export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45
export VF_PROJECT_ROOT="/Users/Harsh/Documents/Obsidian Vault/Vyomchara/Projects/Raftaar/video_cco_screening"
cd /tmp/VideoForge
which ffmpeg ffprobe python3   # must all resolve
ffmpeg -version | head -1      # need ≥4.x
echo $SARVAM_API_KEY | wc -c   # must be >1
```

---

## Stage 1 — Extract start frames (MIX beats)

These beats use screenshots from `raftaar_chat_DEMO.html` as frozen start frames.
Open the HTML file in a browser and screenshot each screen at 1920×1080.
Save to `frames/` in the project root.

| Beat | Source screen | File | Must-verify text |
|------|--------------|------|-----------------|
| 05 | s9 — @raftaar SP bot | `frames/beat_05.png` | "⚡ Copilot" chip, "Send north → RIA" |
| 06 | `442/25 Coal theft` channel | `frames/beat_06.png` | **"442/25 · Coal theft"** (mandatory) |
| 07 | s7 — evidence camera | `frames/beat_07.png` | "SHA-256" chip, geo chip |
| 08 | s8 — Pending in RIA | `frames/beat_08.png` | "The bot only drafts. The officer decides." |
| 09 | #dhanbad-range channel | `frames/beat_09.png` | "Dhanbad (2) + Bokaro (1)" |
| 11 | PP Mishra DM | `frames/beat_11.png` | "Court bench ko yahi dikhaata hoon." |

---

## Stage 2 — Generate IRL start frames

These beats use AI-generated images (Flux Pro or GPT-Image-1).
Prompts are in `beats/beat_XX.prompt.md` under "START FRAME" section.

| Beat | Description | File |
|------|-------------|------|
| 01 | Police officer eye + peaked cap, outdoor, extreme macro | `frames/beat_01.png` |
| 02 | Sub-Inspector at organized desk, afternoon light | `frames/beat_02.png` |
| 03 | SP in his office, reviewing case file | `frames/beat_03.png` |
| 14 | **Same file as beat_01** — symlink or copy | `frames/beat_14.png` |

```bash
# After generating frames/beat_01.png:
cp frames/beat_01.png frames/beat_14.png
```

---

## Stage 3 — Clean watermarks off start frames

```bash
vf clean --project raftaar/cco_screening
```
Scrubs AI-generation watermarks from all `.png` files in `frames/` before i2v submission.

---

## Stage 4 — Generate cinematic clips (IRL + MIX beats)

```bash
vf generate --project raftaar/cco_screening
```
Submits all IRL and MIX beats to Kling i2v using `frames/beat_XX.png` as start frames.
Output: `cinematic/beat_01.mp4` … `beat_09.mp4`, `beat_11.mp4`, `beat_14.mp4`

Kling returns async — check status:
```bash
vf status --project raftaar/cco_screening
```

**Beat 14 direction:** Kling i2v prompt (in `beats/beat_14.prompt.md`) instructs 
zoom-OUT from the start frame. Verify the motion is outward before proceeding.

---

## Stage 5 — Render DIGITAL beats (Remotion MG)

```bash
vf overlay --project raftaar/cco_screening
```
Renders Remotion MGSlide compositions for beats 04, 10, 12, 13, 15.
Output: `cinematic/beat_04.mp4` … `beat_15.mp4`

---

## Stage 6 — Generate voiceover

```bash
vf vo --project raftaar/cco_screening \
  --speaker hitesh --pace 0.90 --mode continuous \
  --silent-beats "1,3,14,15"
```
Silent beats: 01, 03, 14, 15 — no VO generated for these.
Output: `vo/vo.wav` + `vo/vo_timings.txt`

**Check after:** `cat vo/vo_timings.txt` — any beat with tempo > 1.15× needs VO trimmed.

---

## Stage 7 — Align + caption

```bash
vf align --project raftaar/cco_screening
vf caption --project raftaar/cco_screening
```
Output: `captions/captions.ass`

---

## Stage 8 — Stitch

```bash
vf stitch --project raftaar/cco_screening \
  --wordmark RAFTAAR \
  --palette-navy 0x0B1A33 \
  --palette-gold 0xD4AF37
```
Concatenates beats 01–15, burns captions, masks watermarks, muxes VO + music.
Output: `outputs/v0.mp4` (no overlays) → `outputs/v1.mp4` (with overlays)

---

## Stage 9 — QA

```bash
vf qa --project raftaar/cco_screening
```

Manual checks after QA passes:
- [ ] Beat 01 → 14 bookend: same officer, reverse motion confirmed
- [ ] Beat 06: "442/25 · Coal theft" text legible on screen
- [ ] Beat 08: "The bot only drafts. The officer decides." readable in banner
- [ ] Beat 12: "Dhanbad, Jharkhand." on screen
- [ ] Beat 14: Indian tricolour visible, battalion at salute
- [ ] No word "startup", "SaaS", "deep-tech" in any caption
- [ ] Total runtime: 118–122s

---

## Stage 10 — Ship

```bash
vf ship --project raftaar/cco_screening --masters 16x9
```
Output: `outputs/16x9_master.mp4` — the deliverable.

---

## Hotfix any stage → see `HOTFIX.md`
