#!/usr/bin/env bash
# Install skills from skills/ into .agents / Claude Code / OpenCode folders.
#
# Usage:
#   ./scripts/install.sh [--agents] [--claude] [--opencode] [--all] [--copy] [--project DIR] [skill ...]
#
# Defaults: --agents (~/.agents/skills), symlinks, global folder.
# Target flags can be combined (e.g. --agents --claude).
# LibreChat has no local skills folder — install from GitHub in the UI
# (see docs/librechat.md).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"

declare -a targets=()
mode="symlink"
project=""
declare -a wanted=()

add_target() {
  local t="$1" existing
  if [[ ${#targets[@]} -gt 0 ]]; then
    for existing in "${targets[@]}"; do
      [[ "$existing" == "$t" ]] && return 0
    done
  fi
  targets+=("$t")
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agents)   add_target "agents"; shift ;;
    --claude)   add_target "claude"; shift ;;
    --opencode) add_target "opencode"; shift ;;
    --all)      add_target "agents"; add_target "claude"; add_target "opencode"; shift ;;
    --copy)     mode="copy"; shift ;;
    --project)  project="${2:?--project needs a directory}"; shift 2 ;;
    --project=*) project="${1#--project=}"; shift ;;
    -h|--help)  sed -n '2,10p' "${BASH_SOURCE[0]}"; exit 0 ;;
    --*)        echo "Unknown option: $1" >&2; exit 1 ;;
    *)          wanted+=("$1"); shift ;;
  esac
done

if [[ ${#targets[@]} -eq 0 ]]; then
  targets=(agents)
fi

# Resolve a relative --project to an absolute path once, up front.
if [[ -n "$project" && "$project" != /* ]]; then
  project="$PWD/$project"
fi

install_one() {
  local target="$1" skill="$2" dest_dir="$3"
  local dest="$dest_dir/$skill"
  case "$dest" in
    */skills/*) ;;
    *) echo "Refusing to install outside a skills/ dir: $dest" >&2; return 1 ;;
  esac
  mkdir -p "$dest_dir"
  rm -rf "$dest"
  if [[ "$mode" == "symlink" ]]; then
    ln -s "$SKILLS_DIR/$skill" "$dest"
    echo "linked  $dest -> $SKILLS_DIR/$skill"
  else
    cp -R "$SKILLS_DIR/$skill" "$dest"
    echo "copied  $dest"
  fi
}

for dir in "$SKILLS_DIR"/*/; do
  [[ -d "$dir" ]] || continue
  skill="$(basename "$dir")"
  [[ "$skill" == _* || "$skill" == .* ]] && continue
  [[ -f "$dir/SKILL.md" ]] || { echo "skip $skill: no SKILL.md" >&2; continue; }
  if [[ ${#wanted[@]} -gt 0 ]]; then
    found=0
    for w in "${wanted[@]}"; do [[ "$w" == "$skill" ]] && found=1; done
    [[ $found -eq 0 ]] && continue
  fi
  for target in "${targets[@]}"; do
    case "$target" in
      # Global OpenCode lives in ~/.config/opencode; project installs use
      # .opencode/skills (see docs/opencode.md).
      opencode) dest_dir="${project:+$project/.opencode/skills}"; [[ -z "$project" ]] && dest_dir="$HOME/.config/opencode/skills" ;;
      claude)   dest_dir="${project:+$project/}.claude/skills" ;;
      agents)   dest_dir="${project:+$project/}.agents/skills" ;;
    esac
    [[ "$dest_dir" != /* ]] && dest_dir="$HOME/$dest_dir"
    install_one "$target" "$skill" "$dest_dir"
  done
done

if [[ ${#wanted[@]} -gt 0 ]]; then
  for w in "${wanted[@]}"; do
    [[ -d "$SKILLS_DIR/$w" ]] || echo "warning: unknown skill '$w'" >&2
  done
fi
