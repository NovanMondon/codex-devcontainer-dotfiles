#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"

if [ "$codex_home" = "/var/lib/codex-home" ]; then
  for _ in $(seq 1 60); do
    [ -f /run/codex-secure.ready ] && break
    if [ -f /run/codex-secure.failed ]; then
      printf 'dotfiles: codex-secure Feature initialization failed\n' >&2
      exit 1
    fi
    sleep 1
  done
  if [ ! -f /run/codex-secure.ready ]; then
    printf 'dotfiles: timed out waiting for codex-secure Feature initialization\n' >&2
    exit 1
  fi
fi

"$repo_dir/scripts/install-config.sh" "$codex_home"

if [ "$codex_home" != "/var/lib/codex-home" ]; then
  printf 'dotfiles: warning: CODEX_HOME is %s; the codex-secure Feature normally sets /var/lib/codex-home\n' "$codex_home" >&2
fi
