# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history          # Share history between terminals
setopt hist_ignore_dups       # Don't record consecutive duplicates
setopt hist_ignore_space      # Commands starting with a space aren't saved
setopt inc_append_history     # Write to history immediately, not on exit

# --- Navigation ---
setopt auto_cd                # Type a directory name to cd into it
setopt auto_pushd             # cd pushes old dir onto the stack
setopt pushd_ignore_dups
setopt extended_glob          # Advanced globbing (^negation, etc.)

# --- Completion ---
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                    # Arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'   # Case-insensitive
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} # Colored results

# --- Keybindings ---
bindkey -e                    # Emacs-style line editing (Ctrl-A, Ctrl-E...)
# bindkey -v                  # ...or use this for Vim-style editing
bindkey '^[[A' history-search-backward   # Up arrow: search history by prefix
bindkey '^[[B' history-search-forward    # Down arrow

# --- Prompt ---
autoload -Uz vcs_info
precmd() { vcs_info }
setopt prompt_subst
zstyle ':vcs_info:git:*' formats ' (%b)'
PROMPT='%F{cyan}%~%f%F{yellow}${vcs_info_msg_0_}%f %(?.%F{green}.%F{red})❯%f '
RPROMPT='%F{240}%*%f'

# --- Aliases ---
alias ll='ls -lah'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'
alias v='vim'

# --- Environment ---
export EDITOR=vim
export PATH="$HOME/.local/bin:$PATH"

# --- Optional plugins (install separately, see below) ---
# source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
