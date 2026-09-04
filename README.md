# Codex Dev Container dotfiles

These dotfiles complement the `codex-secure` Dev Container Feature. They keep
personal Codex policy separate from project repositories and connect both WSL2
distributions to one shared agent-skills directory.

No credentials belong in this repository. In particular, never add
`~/.codex/auth.json` or an API key.

## Install in each WSL distribution

Clone this repository in each WSL distribution and run:

```bash
./install-wsl.sh
```

This creates:

```text
~/.agents/skills -> /mnt/d/codex/agents-skills
```

Set `AGENTS_SKILLS_DIR` before running the script if the shared directory is
elsewhere. The script refuses to replace an existing file, directory, or a
symlink with a different target.

It also installs `codex/config.toml` into `${CODEX_HOME:-$HOME/.codex}`. A
different existing configuration is saved as `config.toml.before-dotfiles`.

## Install in Dev Containers

Add these values to VS Code User Settings:

```jsonc
{
  "dotfiles.repository": "novanmondon/codex-devcontainer-dotfiles",
  "dotfiles.targetPath": "~/dotfiles",
  "dotfiles.installCommand": "install-devcontainer.sh"
}
```

With the `codex-secure` Feature enabled, `CODEX_HOME` is
`/var/lib/codex-home`; the installer writes `config.toml` there while the WSL
`auth.json` remains a separate read/write bind mount.

The complete example, including `dev.containers.defaultFeatures`, is in
`vscode-settings.example.jsonc`.

## Managed Codex policy

The installed configuration uses:

- `approval_policy = "on-request"`;
- `sandbox_mode = "workspace-write"`;
- file-backed credentials; and
- no network access from commands inside the Codex workspace-write sandbox.

Network access can still be requested through Codex approval. The outer
container firewall independently restricts destinations.
