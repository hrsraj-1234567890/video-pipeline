# HOTFIX — Change Any Beat Without Re-Running Everything

The pipeline is idempotent. Each beat is independent. 
Changing one beat never forces a full re-run.

---

## The 3-step hotfix

### Step 1 — Edit the target file

| What you want to change | File to edit |
|------------------------|--------------|
| Visual / cinematic prompt | `beats/beat_XX.prompt.md` |
| VO line | `beat_sheet.yaml` → find `id: beat_XX` → edit `voiceover.text` |
| Caption text | `beat_sheet.yaml` → find `id: beat_XX` → edit `caption.text` |
| Overlay (chip label, lower third) | `beat_sheet.yaml` → `overlay.` fields |
| MG slide layout/colors | `beats/beat_XX.prompt.md` (Remotion section) |
| Start frame | Replace `frames/beat_XX.png` with new file |

### Step 2 — Mark beat as stale in manifest

Open `manifest.lock.json`. Find the entry for your beat. Change `"status": "ready"` → `"status": "pending"`.

```json
{ "id": "beat_06", "status": "pending", ... }
```

### Step 3 — Re-run only what changed

```bash
cd /tmp/VideoForge
export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45
PROJECT=raftaar/cco_screening
BEAT=beat_06    # ← change this
```

**Visual change** (cinematic/IRL/MIX beat):
```bash
vf generate --project $PROJECT --beat $BEAT
vf stitch --project $PROJECT        # re-assembles with the new clip in place
vf qa --project $PROJECT
```

**VO change only** (no video regeneration):
```bash
vf vo --project $PROJECT --beat $BEAT
vf align --project $PROJECT --beat $BEAT
vf caption --project $PROJECT
vf stitch --project $PROJECT
vf qa --project $PROJECT
```

**Caption change only** (fastest — no AI calls):
```bash
vf caption --project $PROJECT
vf stitch --project $PROJECT
```

**MG slide change** (DIGITAL beats 04, 10, 12, 13, 15):
```bash
vf overlay --project $PROJECT --beat $BEAT
vf stitch --project $PROJECT
vf qa --project $PROJECT
```

---

## Hotfix scope guide

| Change | Stages to re-run | Est. time |
|--------|-----------------|-----------|
| Caption text only | caption → stitch | ~30s |
| VO line only | vo → align → caption → stitch | ~2min |
| MG slide (DIGITAL) | overlay → stitch | ~3min |
| IRL/MIX cinematic prompt | generate → stitch | ~5–8min (Kling) |
| Start frame swap | clean → generate → stitch | ~6min |
| Cinematic + VO together | generate + vo → align → caption → stitch | ~10min |

---

## Common hotfixes this video will need

**Beat 06 caption text** — if "Coal theft" needs to be more prominent:
```
Edit beat_sheet.yaml → beat_06 → caption.text
Run: vf caption && vf stitch
```

**Beat 01/14 start frame** — if the eye/outdoor framing needs adjustment:
```
Replace frames/beat_01.png
Run: vf clean --beat beat_01 && vf generate --beat beat_01 && vf generate --beat beat_14 && vf stitch
```
Note: beat_14 uses the same start frame as beat_01 — changing beat_01's frame affects both.

**Any Hindi VO line** — if pronunciation/wording needs change:
```
Edit beat_sheet.yaml → voiceover.text for that beat
Run: vf vo --beat BEAT && vf align --beat BEAT && vf caption && vf stitch
```

**Beat 13 typography** (sovereign close MG):
```
Edit beats/beat_13.prompt.md → typography section
Run: vf overlay --beat beat_13 && vf stitch
```

---

## Rule: never re-run the full pipeline for a single-beat change.
Always scope the re-run to the minimum stages affected.
