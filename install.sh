#!/bin/sh
# Prompt Master free layer: install the two skills.
# Usage: ./install.sh [skills-dir]   (default: ~/.agents/skills)
set -eu
DEST="${1:-$HOME/.agents/skills}"
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
mkdir -p "$DEST"
for s in prompt-master-twelve-rings prompt-master-audit; do
  rm -rf "$DEST/$s"
  cp -R "$SRC/$s" "$DEST/$s"
  echo "installed $s -> $DEST/$s"
done
echo "Done. Ask your agent: use prompt-master-twelve-rings on my brief, then audit it."
