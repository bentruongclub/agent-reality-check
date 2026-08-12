#!/usr/bin/env bash
# Install agent-reality-check skills into local agent skill dirs.
# Usage:
#   ./install.sh                 # install to ~/.grok/skills (default)
#   ./install.sh --target cursor # ~/.cursor/skills
#   ./install.sh --target project# ./.cursor/skills (cwd)
#   ./install.sh --target hermes # ~/.hermes/skills
#   ./install.sh --target all    # grok + cursor home
#   ./install.sh --dry-run
#   ./install.sh -h|--help
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="grok"
DRY_RUN=0

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
  exit "${1:-0}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage 0 ;;
    *) echo "Unknown arg: $1" >&2; usage 1 ;;
  esac
done

install_skill() {
  local dest="$1"
  local name="$2"
  local src="$REPO_DIR/SKILLS/$name"
  local skill_dir="$dest/$name"

  if [[ ! -d "$src" ]]; then
    echo "Missing skill source: $src" >&2
    exit 1
  fi

  echo "→ $skill_dir"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  (dry-run) would copy SKILL.md + any scripts/"
    return 0
  fi

  mkdir -p "$skill_dir"
  cp "$src/SKILL.md" "$skill_dir/SKILL.md"
  if [[ -d "$src/scripts" ]]; then
    mkdir -p "$skill_dir/scripts"
    cp -R "$src/scripts/." "$skill_dir/scripts/"
  fi
  echo "  installed"
}

install_all_skills() {
  local dest="$1"
  install_skill "$dest" "reality-check"
  install_skill "$dest" "science"
}

case "$TARGET" in
  grok)
    install_all_skills "${HOME}/.grok/skills"
    ;;
  cursor)
    install_all_skills "${HOME}/.cursor/skills"
    ;;
  project)
    install_all_skills "$(pwd)/.cursor/skills"
    ;;
  hermes)
    install_all_skills "${HOME}/.hermes/skills"
    ;;
  all)
    install_all_skills "${HOME}/.grok/skills"
    install_all_skills "${HOME}/.cursor/skills"
    ;;
  *)
    echo "Invalid --target: $TARGET (use grok|cursor|project|hermes|all)" >&2
    exit 1
    ;;
esac

echo ""
echo "Done. Skills installed: reality-check, science"
echo "Invoke hints:"
echo "  - Load /reality-check (or read SKILL.md) before asserting system state"
echo "  - Delegate independent audit to /science after a check"
echo "  - Script path (if present): <skills>/reality-check/scripts/reality_check.sh"
