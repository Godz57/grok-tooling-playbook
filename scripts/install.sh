#!/usr/bin/env bash
# Install tooling playbook into ~/.grok (rules + AGENTS pointer)
set -euo pipefail
KIT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-global}"

if [[ "$MODE" == "project" ]]; then
  BASE="$(pwd)/.grok"
  echo "Install mode: PROJECT -> $BASE"
else
  BASE="${HOME}/.grok"
  echo "Install mode: GLOBAL -> $BASE"
fi

RULES="$BASE/rules"
AGENTS="$BASE/AGENTS.md"
MARKER="<!-- grok-tooling-playbook -->"

mkdir -p "$RULES"
cp -f "$KIT_ROOT/rules/tooling-playbook.md" "$RULES/tooling-playbook.md"
echo "  rules: tooling-playbook.md"

SNIPPET="$(cat "$KIT_ROOT/agents/AGENTS-snippet.md")"
BLOCK=$(printf '%s\n%s\n%s\n' "$MARKER" "$SNIPPET" "$MARKER")

if [[ -f "$AGENTS" ]]; then
  if grep -qF "$MARKER" "$AGENTS"; then
    # Replace existing marked block (portable-ish via temp + awk)
    awk -v m="$MARKER" -v b="$BLOCK" '
      BEGIN { skip=0 }
      index($0, m) == 1 {
        if (skip==0) { print b; skip=1; next }
        else { skip=0; next }
      }
      skip==0 { print }
    ' "$AGENTS" > "$AGENTS.tmp"
    mv "$AGENTS.tmp" "$AGENTS"
    echo "  AGENTS.md: updated playbook block"
  else
    printf '\n\n%s' "$BLOCK" >> "$AGENTS"
    echo "  AGENTS.md: appended playbook block"
  fi
else
  printf '%s' "$BLOCK" > "$AGENTS"
  echo "  AGENTS.md: created with playbook block"
fi

echo ""
echo "Done. New Grok sessions load ~/.grok/AGENTS.md and rules/tooling-playbook.md"
echo "  Install companion kits as needed (see README)"
