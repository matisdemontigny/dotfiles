# --- Editor ---
export EDITOR=nvim

# --- Completion ---
autoload -Uz compinit && compinit

# --- Keymap (viins) ---
bindkey -v

# --- History ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST

# --- Aliases ---
# FS and terminal
alias c='clear'
alias x='exit'
alias l='ls -G --color=always'
alias la='l -al'
alias ll='l -l'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# editor
alias e='$EDITOR'

# --- Plugins (source these last, syntax highlighting at the very end) ---
source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
