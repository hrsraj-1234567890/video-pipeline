# Contributing a New Video Project

## 1. Initialize

```bash
cd /tmp/VideoForge
vf init raftaar/<video_name> --template product_reel --duration 120 --masters 16x9
```

## 2. Copy workspace to this repo

```bash
cp -r /tmp/VideoForge/projects/raftaar/<video_name> \
  /path/to/Vyomchara-Video-Production/projects/<video_name>
```

## 3. What to commit

✓ Commit:
- `meta_plan.md`
- `beat_sheet.yaml`
- `governance.yaml`
- `manifest.lock.json` (status fields set to `pending`)
- `beats/beat_XX.prompt.md` (all prompt files)
- `README.md` for the project

✗ Never commit:
- `frames/*.png` (binary, AI-generated)
- `cinematic/*.mp4` (binary, Kling output)
- `outputs/*.mp4` (binary, final video)
- `vo/*.wav`, `captions/*.ass` (generated)

## 4. Beat prompt quality bar

Every beat prompt must have:
- **START FRAME** section (image generation brief)
- **KLING i2v MOTION PROMPT** (full generation prompt in a code block)
- **Second-by-second motion timeline**
- **DO NOT INCLUDE** list
- **VO SYNC** note
- Minimum 80 lines

Reference: `projects/cco_screening/beats/beat_01.prompt.md`

## 5. Before pushing

- [ ] All 15 beat prompts authored (no TODOs)
- [ ] `beat_sheet.yaml` VO word counts ≤ 27 per beat
- [ ] `governance.yaml` locked/banned phrases correct for this audience
- [ ] `manifest.lock.json` all statuses = `pending`
- [ ] No API keys or secrets in any file
