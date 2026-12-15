#!/usr/bin/env bash
# Install agent-reality-check skills (reality-check + science) into local skill dirs.
# Usage:
#   ./install.sh                 # install to ~/.grok/skills (default)
#   ./install.sh --target cursor # ~/.cursor/skills
#   ./install.sh --target project # ./.cursor/skills (cwd)
#   ./install.sh --target hermes # ~/.hermes/skills
#   ./install.sh --target all    # grok + cursor home
#   ./install.sh --dry-run
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="grok"
DRY_RUN=0

usage() {
  awk 'NR == 1 { next } /^#/ { sub(/^# ?/, ""); print; next } { exit }' "$0"
  exit "${1:-0}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      if [[ $# -lt 2 ]]; then
        echo "--target needs a value (grok|cursor|project|hermes|all)" >&2
        exit 1
      fi
      TARGET="$2"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage 0 ;;
    *) echo "Unknown arg: $1" >&2; usage 1 ;;
  esac
done

install_skill() {
  local src="$1"
  local dest_root="$2"
  local name="$3"
  local skill_dir="$dest_root/$name"
  echo "→ $skill_dir"
  if [[ ! -d "$src" ]]; then
    echo "  missing source: $src" >&2
    return 1
  fi
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  (dry-run) would copy contents of $src"
    return 0
  fi
  mkdir -p "$skill_dir"
  cp -R "$src"/. "$skill_dir"/
  echo "  installed"
}

install_all_skills() {
  local dest="$1"
  install_skill "$REPO_DIR/SKILLS/reality-check" "$dest" "reality-check"
  install_skill "$REPO_DIR/SKILLS/science" "$dest" "science"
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
echo "Done. Skills: reality-check, science"
echo "Invoke with your agent's skill runner (e.g. /reality-check or /science)."
