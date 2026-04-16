# Dotfiles-managed Zsh config

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# Modular config
source "$HOME/dotfiles/zsh/exports.zsh"
source "$HOME/dotfiles/zsh/aliases.zsh"
source "$HOME/dotfiles/zsh/functions.zsh"

# Local machine-only overrides (not versioned)
[ -f "$HOME/.zsh_local" ] && source "$HOME/.zsh_local"
[ -f "$HOME/.zsh_secrets" ] && source "$HOME/.zsh_secrets"
