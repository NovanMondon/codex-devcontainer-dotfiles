#!/usr/bin/env bash
set -euo pipefail

codex_version="0.152.0"
node_version="22"
nvm_version="0.40.7"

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
