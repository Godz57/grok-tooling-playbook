#!/usr/bin/env bash
# Meta-install: clone (if needed) + install Godz57 Grok kits in recommended order.
# Does not install Docker, Strix binary, ai-memory server, or Playwright — only Grok wrappers/rules.
set -euo pipefail

KIT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROFILE="${1:-full}"
MODE="${2:-global}"   # global | project
ORG="${ORG:-Godz57}"
NO_PULL="${NO_PULL:-0}"

PROFILE="$(echo "$PROFILE" | tr '[:upper:]' '[:lower:]')"
if [[ "$PROFILE" == "project" ]]; then
  MODE="project"
  PROFILE="full"
fi
if [[ "${2:-}" == "project" || "${1:-}" == "project" ]]; then
  MODE="project"
fi
if [[ "${1:-}" == "project" ]]; then
  PROFILE="full"
fi

# Allow: install-stack.sh core project
case "${1:-}" in
  core|dev|security|full) PROFILE="$1" ;;
esac
case "${2:-}" in
  project|global) MODE="$2" ;;
esac

PARENT="$(cd "$KIT_ROOT/.." && pwd)"
if [[ -d "$PARENT/grok-superpowers" ]]; then
  SOURCE_ROOT="${SOURCE_ROOT:-$PARENT}"
else
  SOURCE_ROOT="${SOURCE_ROOT:-$HOME/.grok/src}"
fi
CLONE_ROOT="${CLONE_ROOT:-$SOURCE_ROOT}"

case "$PROFILE" in
  core)
    KITS=(grok-tooling-playbook grok-superpowers grok-craftsman)
    ;;
  dev)
    KITS=(grok-tooling-playbook grok-superpowers grok-craftsman grok-loops grok-ai-memory)
    ;;
  security)
    KITS=(grok-tooling-playbook grok-superpowers grok-craftsman grok-pentest grok-strix grok-cyber-skills)
    ;;
  full)
    KITS=(
      grok-tooling-playbook
      grok-superpowers
      grok-craftsman
      grok-loops
      grok-pentest
      grok-strix
      grok-cyber-skills
      grok-ai-memory
    )
    ;;
  *)
    echo "Unknown profile: $PROFILE (use core|dev|security|full)"
    exit 1
    ;;
esac

echo "=== Godz57 Grok stack install ==="
echo "  Profile:     $PROFILE"
echo "  SourceRoot:  $SOURCE_ROOT"
echo "  CloneRoot:   $CLONE_ROOT"
echo "  Target:      $MODE"
echo "  Kits:        ${KITS[*]}"
echo ""

mkdir -p "$CLONE_ROOT"

resolve_kit() {
  local name="$1"
  if [[ "$name" == "grok-tooling-playbook" && -f "$KIT_ROOT/scripts/install.sh" ]]; then
    echo "$KIT_ROOT"
    return
  fi
  if [[ -f "$SOURCE_ROOT/$name/scripts/install.sh" ]]; then
    echo "$SOURCE_ROOT/$name"
    return
  fi
  if [[ -f "$CLONE_ROOT/$name/scripts/install.sh" ]]; then
    echo "$CLONE_ROOT/$name"
    return
  fi
  echo ""
}

ensure_kit() {
  local name="$1"
  local path
  path="$(resolve_kit "$name")"
  if [[ -n "$path" ]]; then
    if [[ "$NO_PULL" != "1" && -d "$path/.git" ]]; then
      echo "  pull: $name" >&2
      git -C "$path" pull --ff-only >/dev/null 2>&1 || echo "    (pull skipped/failed — using local copy)" >&2
    else
      echo "  local: $name -> $path" >&2
    fi
    echo "$path"
    return
  fi
  local dest="$CLONE_ROOT/$name"
  local url="https://github.com/$ORG/$name.git"
  echo "  clone: $url" >&2
  git clone --depth 1 "$url" "$dest"
  if [[ ! -f "$dest/scripts/install.sh" ]]; then
    echo "Clone missing install.sh: $dest" >&2
    return 1
  fi
  echo "$dest"
}

OK=()
FAILED=()

for name in "${KITS[@]}"; do
  echo ""
  echo "---- $name ----"
  if path="$(ensure_kit "$name")"; then
    if [[ "$MODE" == "project" ]]; then
      if bash "$path/scripts/install.sh" project; then
        OK+=("$name")
      else
        FAILED+=("$name")
        echo "  FAILED install" >&2
      fi
    else
      if bash "$path/scripts/install.sh"; then
        OK+=("$name")
      else
        FAILED+=("$name")
        echo "  FAILED install" >&2
      fi
    fi
  else
    FAILED+=("$name")
    echo "  FAILED ensure/clone" >&2
  fi
done

echo ""
echo "=== Summary ==="
echo "  OK:     ${OK[*]:-}"
if [[ ${#FAILED[@]} -gt 0 ]]; then
  echo "  FAILED: ${FAILED[*]}"
  echo "  Re-run failed kits manually after fixing prerequisites."
  exit 1
fi

echo ""
echo "Stack installed. Next:"
echo "  1. Open a NEW Grok session (loads AGENTS.md + rules)"
echo "  2. Ask: 'qual kit uso pra X?' or start with /superpowers"
echo "  3. Optional upstream (not auto-installed):"
echo "     - Docker + Strix CLI + LLM key  (for /strix-scan)"
echo "     - ai-memory server on :49374     (for /memory-handoff)"
echo "     - npm i -g @playwright/cli       (browser smoke)"
echo "  Playbook: https://github.com/$ORG/grok-tooling-playbook"
