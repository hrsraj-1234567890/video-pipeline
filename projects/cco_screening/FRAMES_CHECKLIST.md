# Frames Checklist — Start Frames for i2v

All frames go in: `frames/` (in this folder)  
Complete this before running `vf generate`.

---

## Group A — Screenshot from raftaar_chat_DEMO.html

Open `/Users/Harsh/Downloads/raftaar_chat_DEMO.html` in Chrome.
Screenshot each screen at 1920×1080. Crop to exact screen area.

| File | Screen | Must-verify text (if blurry → fix before generate) |
|------|--------|---------------------------------------------------|
| `frames/beat_05.png` | s9 — @raftaar SP bot DM | "⚡ Copilot" chip · "Send north → RIA" button |
| `frames/beat_06.png` | 442/25 Coal theft channel | **"442/25 · Coal theft"** channel header (MANDATORY) · nudge body text readable |
| `frames/beat_07.png` | s7 — evidence camera | "SHA-256:" chip · geo chip · timestamp chip |
| `frames/beat_08.png` | s8 — Pending in RIA | **"The bot only drafts. The officer decides."** banner (MANDATORY) |
| `frames/beat_09.png` | #dhanbad-range channel | "Dhanbad (2) + Bokaro (1)" text in digest card |
| `frames/beat_11.png` | PP Mishra DM | "Court bench ko yahi dikhaata hoon." reply bubble |

---

## Group B — Generate with Flux Pro / GPT-Image-1

Use the "START FRAME" section of each beat's prompt file as the image generation prompt.

| File | Beat prompt | Key requirement |
|------|-------------|-----------------|
| `frames/beat_01.png` | `beats/beat_01.prompt.md` | Outdoor · extreme macro eye+cap · 80-90% eye fills frame · golden hour |
| `frames/beat_02.png` | `beats/beat_02.prompt.md` | Organized desk · upright officer · NOT chaotic · warm window light |
| `frames/beat_03.png` | `beats/beat_03.prompt.md` | SP's spacious office · India flag behind · command bearing · no camera eye contact |

---

## Group C — Copy (no generation needed)

```bash
cp frames/beat_01.png frames/beat_14.png
```

Beat 14 uses the exact same start frame as beat_01. Kling i2v produces the reverse-zoom 
motion from this frame. Do not generate a separate image for beat_14.

---

## DIGITAL beats (no start frame needed)

Beats 04, 10, 12, 13, 15 are Remotion MGSlide compositions. 
No start frames. They are generated entirely by `vf overlay`.

---

## Status tracker

| Frame | Status |
|-------|--------|
| beat_01.png | ☐ pending |
| beat_02.png | ☐ pending |
| beat_03.png | ☐ pending |
| beat_05.png | ☐ pending |
| beat_06.png | ☐ pending |
| beat_07.png | ☐ pending |
| beat_08.png | ☐ pending |
| beat_09.png | ☐ pending |
| beat_11.png | ☐ pending |
| beat_14.png | ☐ copy of beat_01 |

Mark `✓ ready` when saved to `frames/` and text legibility verified.
