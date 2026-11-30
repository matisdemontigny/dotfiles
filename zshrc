# --- Editor ---
export EDITOR=nvim
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

# --- Completion ---
autoload -Uz compinit && compinit

# --- Keymap (viins) ---
bindkey -v          # keep before fzf init so its bindings apply in insert mode

# --- History ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST

# needs fzf >= 0.48
source <(fzf --zsh)

# --- Aliases ---
# FS and terminal
alias c='clear'
alias x='exit'
alias l='lsd --group-directories-first --color=always'
alias la='l -alg'
alias ll='l -lg'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias pd='cd - > /dev/null'
alias tree='lsd --tree'

# bat
alias cat='bat'
alias rg='batgrep'

# editor
alias e='$EDITOR'

# --- Plugins (source these last, syntax highlighting at the very end) ---
source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
