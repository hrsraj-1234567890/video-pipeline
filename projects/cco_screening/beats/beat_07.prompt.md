# Beat 07 — Evidence Chain: SHA-256 at Capture
# Provider: Kling i2v | Clip type: MIX | Duration: 8s
# Source: raftaar_chat_DEMO.html screen s7 (evidence camera)
# VO: "SHA-256 — capture ke waqt. Geo-tagged. Officer-signed.
#      Evidence is born court-ready at the moment it is created."

---

## CONCEPT
The evidence camera screen. An officer is capturing physical evidence at a scene. 
The moment of capture is also the moment the digital chain-of-custody begins — 
SHA-256 hash is computed on-device before any upload. 
This beat is the direct analog to the CCO's mine closure certificate chain:
just as a mine closure certificate proves a mine was closed under documented conditions,
this proves evidence was captured under documented conditions.

---

## START FRAME — frames/beat_07.png
Extract from raftaar_chat_DEMO.html screen s7 (evidence camera screen).
Manually verify these elements are visible:

CAMERA VIEWFINDER (occupies most of the screen):
- The viewfinder shows a real physical scene being photographed — ideally a document, 
  vehicle, or physical object at a location (not a person's face)
- The scene in the viewfinder should be legible as "evidence" — 
  a vehicle registration plate, a stack of documents, or similar

OVERLAY ELEMENTS (chips/badges overlaid on the viewfinder):
1. SHA-256 chip — prominently visible, showing a partial hash string: "SHA-256: a3f7...d219"
   — this chip must be clearly readable. Gold border on dark background.
2. Geo-tag chip — "24.77°N 86.44°E · Govindpur PS area" or similar coordinates
3. IST timestamp chip — "2026-06-04 · 14:32:07 IST"
4. Officer inset — small circular inset (body-cam style) showing the officer's uniformed 
   upper torso at the top-right corner — confirms who took the photo
5. Northbound toggle at bottom — a toggle or banner: 
   "Northbound as draft · Needs RIA approval before it's on record"
6. §105 BNSS / eSakshya chip at bottom — a small note or chip

CAPTURE BUTTON: Circular shutter button visible at the bottom center of the screen.

---

## KLING i2v MOTION PROMPT

```
A mobile phone in camera mode, held in both hands by a police officer in khaki uniform — 
both khaki-sleeved forearms visible below the phone, the device held at chest height 
and angled downward toward a physical object being photographed as evidence.

The screen shows a camera viewfinder app overlaid with evidence-chain metadata: 
a SHA-256 hash chip in gold border ("SHA-256: a3f7...d219"), a geo-coordinates chip, 
an IST timestamp chip, and a small circular officer-identity inset in the top-right corner. 
At the bottom: a banner or toggle indicating "Needs RIA approval before it's on record."

The object in the viewfinder: a stack of papers or documents laid on a surface, 
partially visible — legible as evidence without being identifiable as any specific case.
OR: a vehicle with a partially visible registration number.
The viewfinder fills most of the phone screen.

BACKGROUND (behind the phone and officer's hands): 
A police station compound or outdoor secured area — a concrete floor, a wall with police 
notice board partially visible in soft bokeh. Late afternoon light. 
The environment communicates: official evidence processing at a police location.

CAMERA (the filming camera, not the phone camera): 
Opens on a medium shot — the phone and the officer's forearms fill most of the frame. 
The phone screen is clearly visible. The background is bokeh.
Camera is static for the first 2 seconds.

MOTION TIMELINE:
0.0–2.0s: Static. The officer is framing the shot on the phone screen — 
           small micro-adjustments to the phone angle as he lines up the capture.
           The SHA-256 chip is visible. The geo and timestamp chips are visible.
           Allow viewer 2 full seconds to register the evidence chain metadata.

2.0–3.5s: The officer's right thumb moves to the circular capture button at the bottom.
           It hovers for 0.5s. Then taps.

3.5–4.5s: ON TAP — the SHA-256 chip PULSES: it brightens to full gold for 0.5s,
           a checkmark icon appears briefly beside it, then it returns to its normal state.
           This pulse is the visual signal: the hash has been computed and locked.
           A very subtle screen flash (white, 0.1s) at the moment of capture — 
           the way a camera app confirms a photo was taken.

4.5–6.5s: The officer lowers the phone slightly to review the captured image.
           The screen now shows the captured photo in the viewfinder area — frozen, 
           with all the metadata chips still overlaid on the captured image.
           A new small chip appears: "Queued for RIA review · Draft" in gold.
           The officer studies the capture confirmation.

6.5–8.0s: The officer moves the phone slightly as if preparing to take another shot.
           The screen returns to live viewfinder mode. The metadata chips are refreshed — 
           timestamp updated to the current second, SHA-256 shows "—" (ready for next capture).
           Camera holds on this state.

SCREEN LEGIBILITY (MANDATORY):
— "SHA-256" label and partial hash string must be readable.
— Geo-tag and timestamp chips must be readable.
— "Northbound as draft" or "Needs RIA approval" text must be readable at bottom.
— The capture button must be visible.

DO NOT INCLUDE: Officer's face, crime scene gore or blood, distressed victims, 
weapon visible in the viewfinder, any legible personal identification of a suspect, 
consumer camera app aesthetics (no Instagram, no VSCO-style filters), 
the phone operator fumbling or struggling with the device.
```

---

## VO SYNC
0.0s: Score from beat_06 transitions — slightly upward in energy.
0.5s: "SHA-256 — capture ke waqt." — chip visible on screen. Let it land.
2.5s: "Geo-tagged." — geo chip visible.
3.5s: "Officer-signed." — officer inset visible, thumb on capture button.
5.0s: "Evidence is born court-ready at the moment it is created." — post-capture, 
       the "Queued for RIA review" chip appearing as this line concludes.

## CAPTION
Text: "SHA-256 AT CAPTURE.\nCOURT-READY FROM THE FIRST FRAME."
Timing: appears at 3.0s, holds to end.
