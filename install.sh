#!/usr/bin/env bash
# Cinematic AI Video Skills — honest one-command local install.
# What it does: copies skills/ + agents/ + catalogue/ + templates/ into a target folder.
# What it does NOT do: no network, no account, no AI-platform registration.
# Usage: ./install.sh [target-dir]   (default: ./tooljet-cinematic-skills)
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-./tooljet-cinematic-skills}"
mkdir -p "$DEST"
for d in skills agents catalogue templates docs assets; do
  mkdir -p "$DEST/$d"
  cp -R "$SRC/$d/." "$DEST/$d/"
done
cp "$SRC/README.md" "$SRC/INSTALL.md" "$DEST/"
echo "Installed to: $DEST"
echo "Skills:    $(ls "$DEST/skills" | wc -l | tr -d ' ') files"
echo "Agents:    $(ls "$DEST/agents" | wc -l | tr -d ' ') files"
echo "Catalogue: $(ls "$DEST/catalogue" | wc -l | tr -d ' ') files (509 entries)"
echo "Next: paste any skill file into your AI assistant, or point your skills folder at $DEST/skills"
