# Vyomchara Video Production

Sovereign institutional video production system for Vyomchara Pvt Ltd.

Covers every video type: product films, pitch reels, founder social, screening cuts, QR shorts.
Engine: [VideoForge](https://github.com/hrsraj-1234567890/VideoForge.git) — clone separately as the runner.

---

## Repo structure

```
Vyomchara-Video-Production/
├── README.md          ← you are here
├── QUICKSTART.md      ← first video in < 15 minutes
├── HOTFIX.md          ← change any beat without re-running everything
│
├── brand/             ← Tier 0: who we are (changes rarely)
│   ├── global.yaml    ← Vyomchara-wide philosophy, archetypes, psychology doors
│   ├── rules.yaml     ← coherence rules (which audience × archetype combos are valid)
│   └── raftaar.yaml   ← RAFTAAR-specific: audiences, pains, psychology, locked/banned
│
├── craft/             ← timeless production knowledge (reused across all videos)
│   ├── police_psychology.md      ← pride-framing rules, what to never show
│   ├── indian_acts.md            ← DPDPA/BNS/BNSS/BSA/CCTNS/ICJS reference
│   ├── aesthetic_system.md       ← colour, light, type, lens, grade system
│   ├── retention_psychology.md   ← hook, micro-payoff cadence, conversion seam
│   ├── continuity_rules.md       ← character locks, setting reuse, grade arc
│   └── music_sound.md            ← music brief, SFX, VO ducking, stingers
│
├── pipeline/          ← how to actually run a build
│   ├── stages.md      ← full DAG, all vf commands, stage-by-stage guide
│   ├── providers.md   ← Kling, Sarvam, Remotion, FFmpeg setup + API keys
│   └── qa_checklist.md ← automated + manual QA gates before publish
│
├── templates/         ← beat sheet starters for each video type
│   ├── 120s_product_film.yaml    ← standard 15-beat product film
│   ├── 45s_pitch_teaser.yaml     ← 6-beat pitch teaser
│   └── 33s_founder_social.yaml   ← founder LinkedIn/Reels format
│
├── scripts/
│   └── setup.sh       ← one-shot environment setup
│
└── projects/          ← one folder per video (each is self-contained)
    └── cco_screening/ ← RAFTAAR CCO screening (complete reference example)
```

---

## How a new video gets made

```
1. Read brand/raftaar.yaml        → understand who we are and who we're talking to
2. Copy a template                → start from templates/120s_product_film.yaml
3. Fill meta_plan.md              → thesis, audience slice, psychology arc, locked/banned
4. Write beats/ prompts           → one .prompt.md per beat (see cco_screening/beats/ as reference)
5. Run the pipeline               → vf frames → vf generate → vf vo → vf stitch → vf qa
6. Hotfix anything                → vf hotfix --beat beat_06 --changed prompt
```

Full commands: `pipeline/stages.md`
Full hotfix reference: `HOTFIX.md`

---

## Engine setup (one time)

```bash
git clone https://github.com/hrsraj-1234567890/VideoForge.git /tmp/VideoForge
cd /tmp/VideoForge && pip install -e .
export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45
```

---

## Projects

| Project | Type | Status | Audience |
|---------|------|--------|----------|
| `cco_screening` | 120s product film | prompts complete | CCO Sajeesh Kumar N. |

---

## Rules that never change

- Officers are always upright, engaged, in command. Never weary, never burdened.
- No place names externally (Dhanbad/Jharkhand = audience-specific override only).
- No module codes (M1–M13) in any public-facing text.
- "The bot only drafts. The officer decides." is load-bearing in every product film.
- Two co-founders. No third founder. Somu is never "the CTO".
- Category: *sovereign AI infrastructure for the Republic* — not deep-tech, not startup.
