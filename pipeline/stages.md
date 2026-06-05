# Pipeline Stages — Full Reference

Engine: VideoForge (`vf` CLI at `/tmp/VideoForge/`)
All commands assume `$PROJECT` is set, e.g. `export PROJECT=raftaar/cco_screening`

---

## Full DAG

```
init → plan → frames → clean → generate → overlay → vo → align → caption → stitch → qa → ship
                                   ↑ Kling i2v (async)    ↑ Remotion MG
```

---

## Stage-by-stage

### `vf init`
```bash
vf init $PROJECT --template product_reel --duration 120 --masters 16x9
```
Creates workspace dirs + manifest.lock.json + meta_plan.md stub + beat_sheet.yaml stub.
Templates: `product_reel` · `mg_explainer` · `founder_social` · `qr_short`

---

### `vf frames`
```bash
vf frames --project $PROJECT
```
Collects or generates start frames for all IRL/MIX beats.
- Manual screenshots → drop into `frames/beat_XX.png`
- AI-generated → Flux Pro or GPT-Image-1 using START FRAME section of each beat's prompt

---

### `vf clean`
```bash
vf clean --project $PROJECT
```
Detects and removes AI-generation watermarks from all `frames/*.png` before i2v submission.

---

### `vf generate`
```bash
vf generate --project $PROJECT              # all beats
vf generate --project $PROJECT --beat beat_06   # one beat only
```
Submits IRL + MIX beats to Kling i2v. Async — check progress:
```bash
vf status --project $PROJECT
```
Output: `cinematic/beat_XX.mp4`

---

### `vf overlay`
```bash
vf overlay --project $PROJECT              # all DIGITAL beats
vf overlay --project $PROJECT --beat beat_12   # one MG beat
```
Renders Remotion MGSlide compositions for DIGITAL beats.
Output: `cinematic/beat_XX.mp4` (opaque H.264)
Also renders transparent overlay MOVs for MIX beats: `overlays/beat_XX.mov`

---

### `vf vo`
```bash
vf vo --project $PROJECT --speaker hitesh --pace 0.90
vf vo --project $PROJECT --beat beat_06 --speaker hitesh --pace 0.90
```
Sarvam Bulbul v2 TTS. Atempo-fit to exact 8s duration.
After running: check `vo/vo_timings.txt` — any beat > 1.15× tempo needs VO trimmed.
API key: `export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45`

---

### `vf align`
```bash
vf align --project $PROJECT
```
Fixed-transcript forced alignment (aeneas/MFA) → `vo/cues.json`
Sync invariant: every caption window ⊆ its VO cue ±80ms.

---

### `vf caption`
```bash
vf caption --project $PROJECT
```
ASS caption file from `cues.json`. Output: `captions/captions.ass`
Change caption text → edit `beat_sheet.yaml` → re-run only `vf caption && vf stitch`.

---

### `vf stitch`
```bash
vf stitch --project $PROJECT \
  --wordmark RAFTAAR \
  --palette-navy 0x0B1A33 \
  --palette-gold 0xD4AF37
```
1. Concatenates all beats in order
2. Burns ASS captions
3. Drops branded watermark mask over Kling watermark region
4. Muxes VO + ducked music
5. `+faststart` for web streaming
Output: `outputs/v0.mp4` (no overlays) → `outputs/v1.mp4` (with overlays)

---

### `vf qa`
```bash
vf qa --project $PROJECT
```
Automated gate — blocks `vf ship` on failure:
- Duration ±50ms of manifest spec
- Loudness: −14 LUFS, true-peak ≤ −1 dBTP
- Caption ↔ VO sync ±80ms
- Banned-word lint (reads governance.yaml banned_phrases)
- Locked-phrase presence (reads governance.yaml locked_phrases)
- Watermark detection on final frames
- Legibility check at 720p downsample

Manual QA after automated pass: `pipeline/qa_checklist.md`

---

### `vf ship`
```bash
vf ship --project $PROJECT --masters 16x9
```
Per-platform sibling masters at correct LUFS/aspect.
Output: `outputs/16x9_master.mp4` — the deliverable.

---

## Hotfix any stage

See `HOTFIX.md` — never re-run the full pipeline for a single-beat change.
