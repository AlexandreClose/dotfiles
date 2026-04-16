#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$HOME/.dotfiles-backup/$STAMP"
mkdir -p "$BACKUP_DIR"

backup_and_link() {
  local src="$1"
  local dst="$2"
  local rel
  local backup_target

  mkdir -p "$(dirname "$dst")"
  rel="${dst#$HOME/}"
  backup_target="$BACKUP_DIR/$rel"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$(dirname "$backup_target")"
    mv "$dst" "$backup_target"
  fi
  ln -s "$src" "$dst"
}

backup_and_link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
backup_and_link "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
backup_and_link "$DOTFILES_DIR/ssh/config" "$HOME/.ssh/config"

backup_and_link "$DOTFILES_DIR/config/karabiner/karabiner.json" "$HOME/.config/karabiner/karabiner.json"
backup_and_link "$DOTFILES_DIR/config/flashspace/profiles.json" "$HOME/.config/flashspace/profiles.json"
backup_and_link "$DOTFILES_DIR/config/flashspace/settings.json" "$HOME/.config/flashspace/settings.json"
backup_and_link "$DOTFILES_DIR/config/jgit/config" "$HOME/.config/jgit/config"
backup_and_link "$DOTFILES_DIR/config/gh/config.yml" "$HOME/.config/gh/config.yml"

if command -v brew >/dev/null 2>&1; then
  brew bundle --file="$DOTFILES_DIR/Brewfile"
fi

echo "Dotfiles installed. Backup: $BACKUP_DIR"
