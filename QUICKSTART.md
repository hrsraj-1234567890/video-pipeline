# Quickstart — First Video in 15 Minutes

---

## Step 1 — Engine setup (one time, ~3 min)

```bash
git clone https://github.com/hrsraj-1234567890/VideoForge.git /tmp/VideoForge
cd /tmp/VideoForge && pip install -e .

export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45
# Kling keys — get from KlingAI portal:
export KLING_ACCESS_KEY=<your_key>
export KLING_SECRET_KEY=<your_secret>
```

---

## Step 2 — Pick the right template

| Video type | Template | Beats | Runtime |
|------------|----------|-------|---------|
| Product film / pitch | `templates/120s_product_film.yaml` | 15 × 8s | 120s |
| Quick pitch teaser | `templates/45s_pitch_teaser.yaml` | 6 × 7.5s | 45s |
| Founder LinkedIn/Reels | `templates/33s_founder_social.yaml` | 5 × 6s + logo | 33s |

---

## Step 3 — Initialize the project

```bash
cd /tmp/VideoForge
vf init raftaar/<your_video_name> --template product_reel --duration 120 --masters 16x9
```

A workspace is created at `/tmp/VideoForge/projects/raftaar/<your_video_name>/`.

---

## Step 4 — Fill meta_plan.md

Open `projects/raftaar/<name>/meta_plan.md`. Fill in:
- `philosophy` — the one sentence this video argues
- `audience` — pick a slice from `brand/raftaar.yaml` audiences
- `selling_points` — tag each `must` or `should`
- `locked_phrases` — lines that MUST appear on screen or in VO
- `banned_phrases` — words that must never appear

Reference: `projects/cco_screening/meta_plan.md` is a complete example.

---

## Step 5 — Write beat prompts

For each beat in `beat_sheet.yaml`, create a `beats/beat_XX.prompt.md` with:
- **START FRAME** section — image generation prompt for Flux/GPT-Image
- **KLING i2v MOTION PROMPT** — the generation prompt
- **VO line** — what Sarvam will say
- **DO NOT INCLUDE** — what would break the shot

Reference: `projects/cco_screening/beats/` — 15 exhaustive examples.

---

## Step 6 — Run the pipeline

```bash
PROJECT=raftaar/<your_video_name>

vf frames   --project $PROJECT   # generate/collect start frames
vf clean    --project $PROJECT   # watermark scrub
vf generate --project $PROJECT   # Kling i2v (async — check vf status)
vf overlay  --project $PROJECT   # Remotion MG for DIGITAL beats
vf vo       --project $PROJECT --speaker hitesh --pace 0.90
vf align    --project $PROJECT
vf caption  --project $PROJECT
vf stitch   --project $PROJECT --wordmark RAFTAAR
vf qa       --project $PROJECT
vf ship     --project $PROJECT --masters 16x9
```

Output: `projects/raftaar/<name>/outputs/16x9_master.mp4`

---

## Step 7 — Hotfix anything

```bash
# Changed a cinematic prompt:
vf hotfix --project $PROJECT --beat beat_06 --changed prompt

# Changed a VO line:
vf hotfix --project $PROJECT --beat beat_06 --changed vo

# Changed caption text only (~30 seconds):
vf hotfix --project $PROJECT --beat beat_06 --changed caption
```

Full table: `HOTFIX.md`

---

## Reference projects

`projects/cco_screening/` — complete 120s product film, all 15 beats authored, all prompts exhaustive.
Use it as a copy-paste reference for any new video of the same type.
