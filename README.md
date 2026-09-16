# Codex Dev Container dotfiles

devcontainer で codex を使える設定を .devcontainer を変更せずに行うためのdotfilesです。
信頼できるリポジトリで使用してください。

Dev ContainerにNode.jsまたはnpmがない場合は、nvm `0.40.7`を使ってNode.js `22`をインストールします。
既存のNode.jsとnpmがある場合はそのまま利用し、インストーラー実行時点の最新版のCodex CLIをインストールします。
さらに、[NovanMondon/coding-agents](https://github.com/NovanMondon/coding-agents)を取得し、共通の`AGENTS.md`とskillsをCodexの標準配置へ、共通設定とkeymapを`/etc/codex/config.toml`へリンクします。
共通設定の初回配置には管理者権限が必要です。root以外で実行する場合は、対話なしで`sudo`を使えるDev Containerを使用してください。
VS Code User Settingsの例は`vscode-settings.example.jsonc`にあります。
