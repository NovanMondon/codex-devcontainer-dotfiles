# Codex Dev Container dotfiles

個人用Dev Containerの開発環境を自動で整える入口です。
`coding-agents` を `~/.local/share/coding-agents` に取得し、共通の `coding-agents sync` を非対話で実行します。
ツール導入、設定、skills、GitHub MCP、agent-rollbackの処理は [coding-agents](https://github.com/NovanMondon/coding-agents) に集約しています。

## 利用

VS Code User Settingsの例は `vscode-settings.example.jsonc` にあります。
既定Featureとdotfilesを設定すると、作業リポジトリの `.devcontainer` を編集せずに利用できます。
Feature 1.2.0以降はコンテナの作成・起動・接続時にも共通処理を呼びます。Bashを開かない場合も反映します。
以前のFeatureを利用中なら、更新版を取得して一度コンテナを再ビルドしてください。

同じ環境で設定を反映し直したいときは、任意のディレクトリから次を実行します。

```bash
coding-agents sync
```

初回のCodexログインとPATの発行・入力は必要です。自動反映はPATの入力待ちをしません。
手動のsyncは未登録なら非表示入力を案内し、登録済みなら再利用します。
詳細は [共通の導入・更新手順](https://github.com/NovanMondon/coding-agents#readme) と [GitHub MCP](https://github.com/NovanMondon/coding-agents/blob/main/docs/github-mcp.md) にまとめています。

## 開発

機能固有の手動セットアップは追加しません。反映処理はcoding-agents側へ実装し、変更に応じてこの入口から必要な動作確認を行います。
個人用環境のため、自動テストは致命的な問題の防止に絞ります。それ以外は構文チェックと必要な実操作での確認で済ませ、テスト追加やCIを一律の完了条件にはしません。詳細は `AGENTS.md` を参照してください。
このインストーラー単独ではコンテナ起動時の仕組みを追加しません。起動契機はFeature、処理本体はcoding-agentsが担当します。
