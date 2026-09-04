# Codex Dev Container dotfiles

devcontainer で codex を使える設定を .devcontainer を変更せずに行うためのdotfilesです。
信頼できるリポジトリで使用してください。

Dev ContainerにNode.jsまたはnpmがない場合は、nvm `0.40.7`を使ってNode.js `22`をインストールします。
既存のNode.jsとnpmがある場合はそのまま利用し、Codex CLI `0.152.0`をインストールします。
さらに、[NovanMondon/coding-agents](https://github.com/NovanMondon/coding-agents)を取得し、共通の`AGENTS.md`とskillsをCodexの標準配置へリンクします。
VS Code User Settingsの例は`vscode-settings.example.jsonc`にあります。
