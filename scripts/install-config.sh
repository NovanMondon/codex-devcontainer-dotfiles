#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  printf 'usage: %s CODEX_HOME\n' "$0" >&2
  exit 2
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(cd -- "$script_dir/.." && pwd)"
source_config="$repo_dir/codex/config.toml"
codex_home="$1"
target_config="$codex_home/config.toml"
backup_config="$codex_home/config.toml.before-dotfiles"

mkdir -p "$codex_home"
if [ ! -w "$codex_home" ]; then
  printf 'dotfiles: Codex home is not writable: %s\n' "$codex_home" >&2
  exit 1
fi

if [ -f "$target_config" ] && ! cmp -s "$source_config" "$target_config"; then
  cp -p "$target_config" "$backup_config"
  printf 'dotfiles: backed up the previous config to %s\n' "$backup_config"
fi

install -m 0600 "$source_config" "$target_config"
printf 'dotfiles: installed Codex config at %s\n' "$target_config"
