#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_source="${AGENTS_SKILLS_DIR:-/mnt/d/codex/agents-skills}"
skills_parent="$HOME/.agents"
skills_link="$skills_parent/skills"

if [ ! -d "$skills_source" ]; then
  printf 'dotfiles: shared skills directory does not exist: %s\n' "$skills_source" >&2
  exit 1
fi

mkdir -p "$skills_parent"
if [ -L "$skills_link" ]; then
  current_target="$(readlink "$skills_link")"
  if [ "$current_target" != "$skills_source" ]; then
    printf 'dotfiles: %s already points to %s; remove it explicitly before replacing it\n' "$skills_link" "$current_target" >&2
    exit 1
  fi
elif [ -e "$skills_link" ]; then
  printf 'dotfiles: %s already exists and was not changed\n' "$skills_link" >&2
  exit 1
else
  ln -s "$skills_source" "$skills_link"
  printf 'dotfiles: linked %s -> %s\n' "$skills_link" "$skills_source"
fi

"$repo_dir/scripts/install-config.sh" "$codex_home"
