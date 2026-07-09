#!/bin/bash
# AI Visibility Stack - installer
# Turns the flat .md files in this folder into working Claude skills.
# Each "<name>.md" becomes "~/.claude/skills/<name>/SKILL.md".

set -e
DEST="${1:-$HOME/.claude/skills}"
mkdir -p "$DEST"
count=0
for f in "$(dirname "$0")"/*.md; do
  base="$(basename "$f" .md)"
  [ "$base" = "README" ] && continue
  mkdir -p "$DEST/$base"
  cp "$f" "$DEST/$base/SKILL.md"
  count=$((count+1))
  echo "installed: $base"
done
echo ""
echo "Done. $count skills installed to $DEST"
echo "Open Claude Code and ask for any of them by name, e.g. 'audit my titles'."
