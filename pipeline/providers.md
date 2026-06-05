# Providers — Setup & API Reference

---

## Sarvam (voiceover)

**API key:** `sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45`
```bash
export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45
```

**Default speaker for RAFTAAR:** `hitesh` — bold North-Indian male, correct English/Hindi pronunciation, institutional register. Best for product films targeting government/police audiences.

**Pace:** `0.90` for institutional (slower = more weight). `0.95` for pitch teasers.

**Valid bulbul:v2 speakers:** `hitesh` · `arjun` · `siya` · `riya` · (full list in VideoForge `references/sarvam_voices.md`)
⚠️ `arjun` is NOT valid in bulbul:v2. Use `hitesh` for bold N-Indian male.

**VO word limit per 8s beat:** ≤ 27 words at pace 0.90. Anything over triggers >+15% tempo which sounds rushed.

---

## Kling (video generation)

**Keys:** Get from [KlingAI portal](https://klingai.com)
```bash
export KLING_ACCESS_KEY=<your_key>
export KLING_SECRET_KEY=<your_secret>
```

**Model:** `kling-v2-1-master` (default in beat_sheet.yaml)
**Default:** i2v (image-to-video) for IRL + MIX beats. t2v for beats with no start frame.
**Duration:** 8s per beat. **Aspect:** 16:9.

**Watermark:** Kling places a logo watermark. VideoForge's `vf stitch` drops a branded mask over it automatically. Coordinates are calibrated per Kling version — if they drift, re-locate:
```bash
ffmpeg -y -ss 1.0 -i cinematic/beat_02.mp4 -frames:v 1 /tmp/wm_locate.png
# Note pixel coords → update stitch command --watermark-mask-x/y/w/h
```

---

## Remotion (motion graphics)

**Node version:** ≥ 18
```bash
node --version
cd /tmp/VideoForge/engine/remotion && npm install
```

**Used for:** DIGITAL beats (pure motion-graphics slides — no Kling). Also transparent overlay MOVs for MIX beats.

**Registered primitives:**
- `SidePill` — feature label chip on right side
- `LowerThird` — section header at bottom
- `CopilotChip` — ⚡ AI capability marker
- `HashFlash` — data/hash callout animation
- `WordMark` — RAFTAAR brand wordmark
- `GoldRule` — gold horizontal divider line
- `BorderRule` — minimal frame decoration

---

## FFmpeg (assembly)

```bash
ffmpeg -version | head -1   # need ≥ 4.x with libass + delogo
```

Required filters: `libass` (captions), `delogo` (watermark removal), `loudnorm` (loudness), `xfade` (transitions), `atempo` (VO speed adjustment).

---

## Flux Pro / GPT-Image-1 (start frames)

Used for generating `frames/beat_XX.png` for IRL beats where a photorealistic start frame is needed (no screenshot source available).

No key stored here — use whichever image gen API is active. The START FRAME section in each beat's `.prompt.md` is the generation prompt.

---

## Environment check (run before any build)

```bash
which ffmpeg ffprobe python3 npx
ffmpeg -version | head -1
python3 -c "import yaml; print('yaml ok')"
node --version
echo "SARVAM: $(echo $SARVAM_API_KEY | wc -c) chars"
echo "KLING_ACCESS: $(echo $KLING_ACCESS_KEY | wc -c) chars"
```
