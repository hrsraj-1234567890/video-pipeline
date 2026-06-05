#!/bin/bash
# Vyomchara Video Production — one-shot environment setup
# Run once after cloning this repo.

set -e

echo "=== Vyomchara Video Production Setup ==="

# 1. VideoForge engine
if [ ! -d "/tmp/VideoForge" ]; then
  echo "→ Cloning VideoForge engine..."
  git clone https://github.com/hrsraj-1234567890/VideoForge.git /tmp/VideoForge
else
  echo "→ VideoForge already at /tmp/VideoForge"
fi

cd /tmp/VideoForge
echo "→ Installing VideoForge Python deps..."
pip install -e . -q

# 2. Remotion (for DIGITAL / MG beats)
echo "→ Installing Remotion deps..."
cd /tmp/VideoForge/engine/remotion && npm install --silent

# 3. Check FFmpeg
if ! which ffmpeg > /dev/null; then
  echo "✗ ffmpeg not found. Install via: brew install ffmpeg"
  exit 1
else
  echo "→ ffmpeg: $(ffmpeg -version 2>&1 | head -1)"
fi

# 4. API keys check
echo ""
echo "=== API Keys ==="
echo "Set these in your shell profile (~/.zshrc or ~/.bashrc):"
echo ""
echo "  export SARVAM_API_KEY=sk_wl10mmgi_jj1eWb5qEPVypddgwE0cCU45"
echo "  export KLING_ACCESS_KEY=<your_kling_access_key>"
echo "  export KLING_SECRET_KEY=<your_kling_secret_key>"
echo ""

if [ -z "$SARVAM_API_KEY" ]; then
  echo "⚠  SARVAM_API_KEY not set — VO stage will fail"
else
  echo "✓ SARVAM_API_KEY set"
fi

if [ -z "$KLING_ACCESS_KEY" ]; then
  echo "⚠  KLING_ACCESS_KEY not set — generate stage will fail"
else
  echo "✓ KLING_ACCESS_KEY set"
fi

echo ""
echo "=== Done ==="
echo "Start with: QUICKSTART.md"
echo "Reference project: projects/cco_screening/"
