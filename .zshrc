# Add local bin to PATH
export PATH=$PATH:/home/liam/.local/bin

# ============================================================================
# ZSH COMPLETION SYSTEM
# ============================================================================
autoload -Uz compinit
compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Menu selection for completions
zstyle ':completion:*' menu select

# Better completion for kill command
zstyle ':completion:*:*:kill:*' menu yes select
zstyle ':completion:*:kill:*' force-list always

# Color completion for files
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Cache completions for better performance
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# ============================================================================
# HISTORY CONFIGURATION
# ============================================================================
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000

# Share history between sessions
setopt SHARE_HISTORY

# Append to history file incrementally
setopt INC_APPEND_HISTORY

# Don't record duplicate commands
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS

# Don't record commands starting with space
setopt HIST_IGNORE_SPACE

# Remove superfluous blanks
setopt HIST_REDUCE_BLANKS

# Verify history expansion before executing
setopt HIST_VERIFY

# ============================================================================
# KEY BINDINGS
# ============================================================================
# Use emacs-style keybindings (or use 'bindkey -v' for vim mode)
bindkey -e

# History search with arrow keys
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search

# Ctrl+Left/Right for word navigation
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Home/End keys
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

# Delete key
bindkey "^[[3~" delete-char

# Ctrl+U to delete from cursor to beginning of line
bindkey "^U" backward-kill-line

# ============================================================================
# MODERN ZSH OPTIONS
# ============================================================================
# Auto-cd into directories without typing 'cd'
setopt AUTO_CD

# Push directories onto stack automatically
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

# Correct minor spelling errors
setopt CORRECT

# Allow comments in interactive shell
setopt INTERACTIVE_COMMENTS

# Don't beep on errors
setopt NO_BEEP

# Better globbing
setopt EXTENDED_GLOB

# ============================================================================
# ALIASES
# ============================================================================
# Better ls defaults (if eza is installed, otherwise falls back to ls)
if command -v eza &> /dev/null; then
    alias ls='eza --icons'
    alias ll='eza -l --icons'
    alias la='eza -la --icons'
    alias tree='eza --tree --icons'
else
    alias ll='ls -lh'
    alias la='ls -lah'
fi

# Safety nets
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Oh My Posh prompt
eval "$(oh-my-posh init zsh --config ~/.cache/oh-my-posh/themes/gradient.omp.json)"

# nvm configuration
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Illogical Impulse dotfiles integration
source ~/.config/zshrc.d/dots-hyprland.zsh
source ~/.config/zshrc.d/auto-Hypr.sh
source ~/.config/zshrc.d/shortcuts.zsh
