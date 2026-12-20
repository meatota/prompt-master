#!/bin/sh
# Prompt Master free edition: install the two skills.
# Usage: ./install.sh [skills-dir]   (default: ~/.agents/skills)
#   Claude Code: ./install.sh ~/.claude/skills
#   Codex:       ./install.sh ~/.codex/skills
set -eu
if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "Usage: ./install.sh [skills-dir]  (default: ~/.agents/skills)"
  echo "Installs prompt-master-twelve-rings and prompt-master-audit."
  exit 0
fi
DEST="${1:-$HOME/.agents/skills}"
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
for s in prompt-master-twelve-rings prompt-master-audit; do
  if [ ! -f "$SRC/$s/SKILL.md" ]; then
    echo "error: $SRC/$s/SKILL.md not found; run this from the unzipped/cloned repo root." >&2
    exit 1
  fi
done
mkdir -p "$DEST"
for s in prompt-master-twelve-rings prompt-master-audit; do
  rm -rf "$DEST/$s"
  cp -R "$SRC/$s" "$DEST/$s"
  echo "installed $s -> $DEST/$s"
done
echo "Done. Verify: ls $DEST"
echo "Ask your agent: use prompt-master-twelve-rings on my brief, then audit it."
echo "Uninstall: rm -rf $DEST/prompt-master-twelve-rings $DEST/prompt-master-audit"
