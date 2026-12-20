#!/usr/bin/env sh
# Install /fixprompt and /fastprompt into ~/.claude/skills
set -eu
SRC="$(cd "$(dirname "$0")/.." && pwd)/skills"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
mkdir -p "$DEST"
for skill in fixprompt fastprompt; do
  rm -rf "$DEST/$skill"
  cp -R "$SRC/$skill" "$DEST/$skill"
  echo "Installed /$skill -> $DEST/$skill"
done
echo "Done. Start a new Claude Code session to use /fixprompt and /fastprompt."
