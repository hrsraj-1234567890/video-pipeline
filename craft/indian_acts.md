# Indian Acts & Initiatives — Alignment Map

The film positions RAFTAAR as **sovereign infrastructure built around the laws of the Republic**. This document is the master alignment list — every Act / scheme / policy RAFTAAR can legitimately claim alignment with, what it means, and exactly how it shows up on screen.

Use this when filling Beat 10 stamps, Beat 11 sovereign-land overlay, and the Beat 04 brand-reveal microcopy.

---

## Tier 1 — Core legal anchors (must appear in film)

These are the laws RAFTAAR is **architecturally built for**. Use specific section numbers where possible — senior officers read this as proof of literacy.

### 1. Bharatiya Nyaya Sanhita 2023 (BNS)
- **What it is**: India's new substantive criminal code, replaces IPC. Effective 1 July 2024.
- **RAFTAAR claim**: M2 Section Tagger maps incident text → BNS section with confidence band. Trained on Indian penal vocabulary, not IPC-legacy.
- **Show how**:
  - Beat 05 — UI overlay: "BNS § 103 — Murder · confidence 0.94". Officer accepts with one tap.
  - Beat 10 stamp — "BNS 2023 · Native"

### 2. Bharatiya Nagarik Suraksha Sanhita 2023 (BNSS)
- **What it is**: India's new criminal procedure code, replaces CrPC. Effective 1 July 2024. Mandates **digital-first investigation**, electronic supervision, time-bound charge-sheet filing, mandatory videography of search & seizure (§ 105), e-FIR.
- **RAFTAAR claim**: Every BNSS deadline (60/90 days, supervision rollups, IO handover) tracked in real time. M9 court-bridge surface aligns with BNSS § 193 supervision.
- **Show how**:
  - Beat 06 — pipeline animates from "FIR · BNSS § 173" → "Charge-sheet · BNSS § 193". Timeline visible.
  - Beat 10 stamp — "BNSS 2023 · Deadline-aware"

### 3. Bharatiya Sakshya Adhiniyam 2023 (BSA)
- **What it is**: India's new evidence law, replaces Indian Evidence Act 1872. **§ 63** establishes admissibility of electronic records; **§ 63(4) certificate** is mandatory for digital evidence to be court-admissible.
- **RAFTAAR claim**: M10 chain-of-custody scorer auto-generates BSA § 63(4) certificates with chain integrity hash, BSA-cert path, and § 79A IT Act examiner empanelment trail.
- **Show how**:
  - Beat 07 / Beat 13 — BSA § 63(4) certificate emerges with verification tick.
  - Beat 10 stamp — "BSA § 63(4) · Court-ready"

### 4. Digital Personal Data Protection Act 2023 (DPDPA)
- **What it is**: India's data protection law. Mandates lawful processing, purpose limitation, data sovereignty, breach reporting, data principal rights.
- **RAFTAAR claim**: All PII district-local, encrypted at rest, role-stratified access (Stratum-0/1/2), audit trail, never leaves Indian soil. Cross-mount = filesystem, not API. SP scratch (Stratum-0) writer-only.
- **Show how**:
  - Beat 11 — lock-and-shield visual + "DPDPA-compliant · district-local PII"
  - Beat 10 stamp — "DPDPA 2023 · By design"

### 5. Crime and Criminal Tracking Network & Systems (CCTNS)
- **What it is**: NCRB's national police IT backbone. Runs on CAS v4.5 (Windows-7-era stack in many states) → v5 imminent. Every PS uses it. RAFTAAR sits **in front of** CCTNS — vertical, paste-coupled.
- **RAFTAAR claim**: Tab-by-tab clipboard contract; CCTNS remains system-of-record after RAFTAAR decisions print. Zero API coupling = zero NIC dependency for deployment.
- **Show how**:
  - Beat 06 — clipboard payload writes to CCTNS tab silently in background overlay.
  - Beat 10 stamp — "CCTNS · Native paste-coupled"

### 6. Inter-operable Criminal Justice System (ICJS)
- **What it is**: NIC's interop platform across CCTNS (police), e-Courts (judiciary), e-Prosecution, e-Prisons, e-Forensics. The five pillars share data via ICJS.
- **RAFTAAR claim**: Court-letter pipeline + chargesheet output ICJS-compatible. M9 court-bridge respects ICJS exchange contracts.
- **Show how**:
  - Beat 10 stamp — "ICJS · Interoperable"

### 7. Digital India (2015–)
- **What it is**: Government-wide digital transformation programme under MeitY.
- **RAFTAAR claim**: Embodies Digital India for the policing pillar.
- **Show how**:
  - Beat 10 stamp — "Digital India · Aligned" (with the program's saffron-blue lockup hint, not the official logo — we use a stylized chevron to avoid trademark friction)
  - Beat 04 microcopy — "Built under Digital India"

### 8. Make in India (2014–)
- **What it is**: Manufacturing & tech-sovereignty programme under DPIIT. Lion-and-cog mark.
- **RAFTAAR claim**: Designed in Bharat, built in Bharat, by Bharatiya engineers (IIT Kanpur founders, IIT-ISM Dhanbad TEXMiN incubated).
- **Show how**:
  - Beat 11 — "Designed & Built in Bharat" overlay alongside the on-soil visual.
  - Beat 10 stamp — "Make in India"

### 9. IndiaAI Mission (2024–)
- **What it is**: ₹10,372 cr mission (MeitY, March 2024) — sovereign AI compute, India Datasets Platform, Application Development Initiative, IndiaAI Innovation Centre. RAFTAAR sits cleanly inside the *application* pillar for the policing vertical.
- **RAFTAAR claim**: Sovereign AI infrastructure for the Republic — IndiaAI's policing-vertical exemplar.
- **Show how**:
  - Beat 10 stamp — "IndiaAI Mission"
  - Beat 11 microcopy — "Sovereign AI on Indian soil"

---

## Tier 2 — Sectoral / forensic anchors (sprinkled, not headline)

These add **credibility through specificity** but don't earn stamp screen-time. They appear in Beat 09 (Frame as Case provenance), Beat 13 (after-work pride), and the closing description copy.

### 10. Section 79A, IT Act 2000
- **What**: Empanelment of "Examiner of Electronic Evidence" by Central Government for § 65B-equivalent (now BSA § 63) examination. Required for court-defensible digital forensics.
- **RAFTAAR use**: Forensic mode artefacts cite § 79A examiner trail in chain-of-custody.
- **Where**: Beat 13 supplemental overlay micro-text.

### 11. CERT-In Directions (April 2022)
- **What**: Mandatory 6-hour incident reporting, 180-day log retention, KYC for VPS/VPN providers. India's cyber-incident hygiene baseline.
- **RAFTAAR use**: Audit log retention defaults exceed CERT-In minimums.
- **Where**: Beat 11 micro-text under sovereignty stamp.

### 12. Information Technology Act 2000 (with 2008 amendments)
- **What**: India's foundational cyber & electronic records law. § 65B → BSA § 63 transition.
- **RAFTAAR use**: Legacy compatibility — old § 65B certificates still produceable for pre-2024 cases.
- **Where**: Background — supports BSA stamp.

### 13. e-Sakshya
- **What**: MHA's digital-evidence platform under BNSS § 105 mandate (videography of search & seizure).
- **RAFTAAR use**: Operator videography handoff aligns with e-Sakshya ingest contract.
- **Where**: Beat 07 background — videography evidence pulls into linkage layer.

### 14. National Cybercrime Reporting Portal · I4C
- **What**: MHA's Indian Cyber Crime Coordination Centre. State cyber cells run on this backbone.
- **RAFTAAR use**: Cyber-cell SI role (D3d in meta plan) ingests via I4C-compatible substrate.
- **Where**: Beat 09 / Beat 12 background frame.

### 15. NCRB & Crime in India report
- **What**: National Crime Records Bureau — keeper of national crime statistics.
- **RAFTAAR use**: Aggregate insights compatible with NCRB schemas (range_dig dashboard).
- **Where**: Beat 14 — "Bharat Rises" scale map cites NCRB-shape data flows in micro-text.

### 16. NM-ICPS (National Mission on Interdisciplinary Cyber-Physical Systems)
- **What**: DST's mission for CPS technology hubs. TEXMiN (IIT-ISM Dhanbad) is an NM-ICPS hub — Vyomchara incubation lineage.
- **RAFTAAR use**: Pedigree credential. NM-ICPS lineage attests sovereign-tech origin.
- **Where**: Beat 14 closing micro-text "Incubated at NM-ICPS hub · TEXMiN, IIT-ISM Dhanbad".

### 17. Modernisation of Police Forces (MPF) Scheme · Police Modernisation
- **What**: MHA's central scheme — state police technology upgrades.
- **RAFTAAR use**: Natural procurement pathway for state pilots.
- **Where**: Not on screen; supports BD copy in description.

### 18. PM Gati Shakti (interoperability mental model)
- **What**: Multi-modal infrastructure interoperability platform.
- **RAFTAAR use**: Metaphor — the way Gati Shakti connects infra, RAFTAAR connects the criminal-justice stack.
- **Where**: Not on screen; copy-side analogy only.

---

## Beat 10 — "The Indian Stack" — exact stamp grid

8s beat, 7 stamps revealed in pulses of ~1.0–1.2s each. Stamps arrange themselves into a 4-up-3-down grid (or 7-arc fan) over a deep-navy field with subtle paper-grain texture. Each stamp emerges with a soft saffron-edge glow and settles with a 200ms motion-blur damp.

| Order | Stamp text (primary) | Stamp text (secondary, small) | Visual cue |
|:---:|---|---|---|
| 1 | **BNS 2023** | Native section mapping | Devanagari "धारा" mark |
| 2 | **BNSS 2023** | Deadline-aware investigation | Clock-glyph |
| 3 | **BSA § 63(4)** | Court-ready electronic evidence | Chain-link glyph |
| 4 | **DPDPA 2023** | District-local PII by design | Padlock + map-outline |
| 5 | **CCTNS** | Native paste-coupled | Tab-stack glyph |
| 6 | **ICJS** | Interoperable across pillars | 5-node ring |
| 7 | **Digital India · Make in India · IndiaAI** | The three umbrellas | Tricolor chevron |

VO over this beat: *"Built for every Act the Republic wrote — and every one she's writing now."* (~16 words; comfortable Sarvam pace).

End-frame holds for 0.5s on all 7 stamps present, then Beat 11 cross-fades in.

---

## Phrase bank — pre-approved Indian-anchor language

Use these phrases verbatim or with minor inflection. They have been audited against the banned list and the sovereign register.

| Use | Phrase |
|---|---|
| The new criminal codes (collectively) | "the new criminal codes" · "Bharatiya criminal codes" · "BNS · BNSS · BSA" |
| Court-admissible digital evidence | "court-ready electronic evidence" · "BSA § 63(4) chain of custody" |
| Data sovereignty | "On Indian soil" · "district-local" · "data that does not leave the Republic" |
| Made in India lineage | "Designed and built in Bharat" · "Sovereign infrastructure for the Republic" · "Made in Bharat, for Bharat" |
| IIT credibility (sparingly) | "From IIT Kanpur. From IIT-ISM Dhanbad." (used once max, Beat 14) |
| The audience | "the officer who took the oath" · "the iron frame" · "the Republic's first responders" |
| CCTNS positioning | "in front of CCTNS, not in place of it" · "paste-coupled, never API-coupled" |
| The pilot | "now in our pilot district" · "field-validated" |

---

## Phrase bank — banned (re-list for VO/caption authoring)

These are banned because they read as startup-cringe, anti-sovereign, or politically inflected:

- "off-the-books" · "off the books"
- "leaked database(s)"
- "game-changer" · "leveraging AI" · "groundbreaking"
- "democratizing" · "cutting-edge" · "next-generation" · "world-class"
- "empower officers" (patronising)
- "disrupting" · "revolutionizing" · "transforming policing"
- "made by Indians for Indians" (replaced by "Made in Bharat, for Bharat")
- Any module code externally (M1–M13)
- Any state/district name externally (use "our pilot district")
- Any politically partisan slogan
- Any reference to specific governments (BJP / Congress / state CMs)

---

## Compliance posture (the one-paragraph elevator)

> RAFTAAR is built around the laws of the Republic, not retrofitted to them. It speaks BNS, runs to BNSS deadlines, produces BSA § 63(4) court-ready certificates, keeps every byte of PII district-local under DPDPA, integrates natively with CCTNS and ICJS, and stands inside the Digital India · Make in India · IndiaAI Mission frame. Sovereign infrastructure for the Republic — by design, not by claim.

Use this paragraph as the verbal scaffold for the description copy when publishing the trailer. Trim to fit the channel.
