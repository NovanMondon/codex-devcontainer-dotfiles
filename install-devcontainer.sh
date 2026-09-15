#!/usr/bin/env bash
set -euo pipefail

codex_version="0.152.0"
node_version="22"
nvm_version="0.40.7"
coding_agents_repository="https://github.com/NovanMondon/coding-agents.git"
coding_agents_dir="$HOME/.local/share/coding-agents"

# nvm, node のインストールと設定
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  nvm_dir="${NVM_DIR:-$HOME/.nvm}"
  nvm_installer="https://raw.githubusercontent.com/nvm-sh/nvm/v${nvm_version}/install.sh"

  export NVM_DIR="$nvm_dir"

  if command -v curl >/dev/null 2>&1; then
    curl --fail --location --silent --show-error "$nvm_installer" | bash
  elif command -v wget >/dev/null 2>&1; then
    wget --quiet --output-document=- "$nvm_installer" | bash
  else
    printf 'dotfiles: curl or wget is required to install Node.js\n' >&2
    exit 1
  fi

  # shellcheck source=/dev/null
  . "$NVM_DIR/nvm.sh"
  nvm install "$node_version"
  nvm alias default "$node_version"
fi

# Codex のインストール
npm install --global --no-audit --no-fund "@openai/codex@$codex_version"

# 共通の AGENTS.md、設定、skillsをインストール
if ! command -v git >/dev/null 2>&1; then
  printf 'dotfiles: git is required to install coding-agents\n' >&2
  exit 1
fi

mkdir -p "$(dirname -- "$coding_agents_dir")"
if [ -d "$coding_agents_dir/.git" ]; then
  git -C "$coding_agents_dir" pull --ff-only
  git -C "$coding_agents_dir" submodule update --init --recursive
elif [ -e "$coding_agents_dir" ]; then
  printf 'dotfiles: %s already exists and is not a Git repository\n' "$coding_agents_dir" >&2
  exit 1
else
  git clone --depth 1 --recurse-submodules --shallow-submodules "$coding_agents_repository" "$coding_agents_dir"
fi

"$coding_agents_dir/install.sh"
