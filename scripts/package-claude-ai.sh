#!/usr/bin/env sh
# Build one ZIP per skill in dist/ for upload in claude.ai (Settings -> Capabilities -> Skills).
# Source is skills/<name>/; Claude-Code-only frontmatter keys are removed from SKILL.md.
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$ROOT/dist"
for skill in fixprompt fastprompt; do
  out="$ROOT/dist/$skill-claude-ai.zip"
  rm -f "$out"
  cp -R "$ROOT/skills/$skill" "$STAGE/$skill"
  sed -e '/^argument-hint:/d' -e '/^disable-model-invocation:/d' \
    "$ROOT/skills/$skill/SKILL.md" > "$STAGE/$skill/SKILL.md"
  if command -v zip >/dev/null 2>&1; then
    (cd "$STAGE" && zip -qr "$out" "$skill")
  elif command -v python3 >/dev/null 2>&1; then
    (cd "$STAGE" && python3 -m zipfile -c "$out" "$skill")
  else
    echo "Error: need 'zip' or 'python3' to build $out" >&2
    exit 1
  fi
  echo "Built $out"
done
echo "Done. Upload the ZIPs in claude.ai under Settings -> Capabilities -> Skills."
