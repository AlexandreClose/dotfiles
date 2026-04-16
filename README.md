# Dotfiles

Managed user configuration for shell and workstation tooling.

## Included
- `zsh/.zshrc`, `zsh/aliases.zsh`, `zsh/exports.zsh`, `zsh/functions.zsh`
- `git/.gitconfig`
- `ssh/config`
- `config/karabiner/karabiner.json`
- `config/flashspace/{profiles.json,settings.json}`
- `config/jgit/config`
- `config/gh/config.yml`
- `Brewfile`

## Install
```bash
~/dotfiles/install.sh
```

## Secrets
Keep secrets in local files not tracked in git:
- `~/.zsh_secrets`
- `~/.zsh_local`

## Notes
- Runtime or heavy app state under `~/.config` (e.g. sockets, extension caches) is intentionally excluded.
