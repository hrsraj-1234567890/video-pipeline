# HOTFIX — Change Any Beat Without Re-Running Everything

The pipeline is idempotent. Editing a prompt file automatically marks that beat stale.
You never manually invalidate — change the file, the pipeline detects it.

---

## The command

```bash
vf hotfix --project raftaar/<name> --beat beat_06 --changed <what>
```

---

## `--changed` values → stages re-run

| `--changed` | What you edited | Stages re-run | Est. time |
|------------|-----------------|---------------|-----------|
| `prompt` | `beats/beat_XX.prompt.md` (cinematic) | generate → stitch → qa | ~8 min |
| `start_frame` | `frames/beat_XX.png` swapped | clean → generate → stitch → qa | ~9 min |
| `vo` | `beat_sheet.yaml` voiceover.text | vo → align → caption → stitch → qa | ~2 min |
| `caption` | `beat_sheet.yaml` caption.text | caption → stitch → qa | ~30 sec |
| `overlay` / `mg` | Remotion MG prompt (DIGITAL beats) | overlay → stitch → qa | ~3 min |
| `generate` | Re-roll a clip (same prompt, new seed) | generate → stitch → qa | ~8 min |
| `stitch` | Assembly settings only | stitch → qa | ~1 min |

**Rule: never run the full pipeline for a single-beat change.**

---

## Common hotfixes

```bash
P=raftaar/cco_screening   # set your project

# Tweak a cinematic prompt
# → edit beats/beat_06.prompt.md, then:
vf hotfix --project $P --beat beat_06 --changed prompt

# Trim a VO line that's too long
# → edit beat_sheet.yaml voiceover.text for beat_06, then:
vf hotfix --project $P --beat beat_06 --changed vo

# Caption text wrong
# → edit beat_sheet.yaml caption.text, then:
vf hotfix --project $P --beat beat_06 --changed caption

# Swap start frame (beat_01 and beat_14 share the same frame — must hotfix both)
# → replace frames/beat_01.png, then:
vf hotfix --project $P --beat beat_01 --changed start_frame
vf hotfix --project $P --beat beat_14 --changed start_frame

# Re-roll a bad Kling clip (same prompt, just re-submit)
vf hotfix --project $P --beat beat_03 --changed generate

# Fix a Remotion MG slide (DIGITAL beats: 04, 10, 12, 13, 15)
# → edit beats/beat_12.prompt.md MG section, then:
vf hotfix --project $P --beat beat_12 --changed mg
```

---

## `--beat` alias on all stage commands

Every stage command also accepts `--beat` as a shorthand for `--only`:

```bash
vf generate --project $P --beat beat_06    # regenerate only beat_06
vf vo       --project $P --beat beat_06    # re-record VO for only beat_06
vf overlay  --project $P --beat beat_13    # re-render only beat_13 MG
```

---

## Checking what's stale before running

```bash
vf status --project raftaar/cco_screening
```

Shows each asset's status: `ready` / `pending` / `stale` / `missing`.
Stale = input file was edited since last produce. Pending = never run.
