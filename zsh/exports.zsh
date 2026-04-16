# Paths
export PATH="$HOME/Library/Python/3.9/bin:$PATH"

# Shell UX
autoload -Uz compinit
compinit
zstyle ':completion:*' menu select
setopt AUTO_MENU
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Plugins
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
# source "$(brew --prefix)/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh"

# AI model
export OLLAMA_MODEL="qwen3-coder:30b"
