# RAFTAAR — CCO Screening Video

**Audience:** Shri Sajeesh Kumar N., Coal Controller of India  
**Runtime:** 120s (15 beats × 8s)  
**Format:** 16:9, H.264, 1920×1080  
**Engine:** VideoForge at `/tmp/VideoForge` (engine only — project files live here in vault)

---

## Folder map

```
video_cco_screening/
├── README.md              ← you are here
├── PIPELINE.md            ← step-by-step production commands
├── HOTFIX.md              ← how to change any beat without re-running everything
├── VO_SCRIPT.md           ← all VO lines compiled, for review before recording
├── FRAMES_CHECKLIST.md    ← which frames to screenshot vs generate
│
├── beat_sheet.yaml        ← all 15 beats (timing, VO, clip type, overlays)
├── meta_plan.md           ← Tier 1 brief: audience, philosophy, psychology arc
├── governance.yaml        ← place-name override, police-pride rule, Sarvam key
├── manifest.lock.json     ← per-beat status tracking (pending/ready/stale)
│
├── beats/                 ← beat_01–15.prompt.md (exhaustive cinematic prompts)
├── frames/                ← start frames (.png) go here before vf generate
├── cinematic/             ← Kling i2v output MP4s land here
├── overlays/              ← Remotion overlay MOVs land here
├── vo/                    ← Sarvam TTS WAV files land here
├── captions/              ← ASS caption files land here
├── outputs/               ← FINAL assembled video lands here
└── renders/ cache/        ← intermediate / cached assets
```

---

## Beat map (quick reference)

| # | Role | Type | VO | CCO hook |
|---|------|------|----|----------|
| 01 | Eye opener | IRL | silent | Pride |
| 02 | Institutional weight | MIX | EN | Paper system ≠ officer failure |
| 03 | SP human stake | IRL | silent | Silence = weight |
| 04 | Philosophy reveal | DIGITAL | EN | "Data never leaves district node" |
| 05 | @raftaar co-investigator | MIX | HI | Analog of SUVIKALP |
| 06 | **Coal theft case** | MIX | HI | **Coal + Jharkhand = CCO domain** |
| 07 | Evidence chain | MIX | HI/EN | Analog of closure cert chain |
| 08 | Authority surface | MIX | EN | Bot drafts, human decides |
| 09 | Cross-district federation | MIX | HI | Analog of 7 CCO field offices |
| 10 | AI provenance | DIGITAL | HI | Analog of mine closure cert audit |
| 11 | Certified delivery | MIX | HI/EN | Analog of CCO issuing certificates |
| 12 | Ground truth: Dhanbad | DIGITAL | HI | His geography, his coal belt |
| 13 | Sovereign close | DIGITAL | HI/EN | "If it works here..." |
| 14 | Battalion + flag | IRL | silent | Republic pride close |
| 15 | Logo outro | DIGITAL | silent | RAFTAAR · Vyomchara |

---

## Quick-change reference

**Change VO line only** → edit `beat_sheet.yaml` → re-run `vf vo` only  
**Change a beat's visual** → edit `beats/beat_XX.prompt.md` → see `HOTFIX.md`  
**Change caption text** → edit `beat_sheet.yaml` caption field → re-run `vf caption && vf stitch`  
**Change timing** → edit `duration_s` in `beat_sheet.yaml` → re-run everything from `vf vo`
