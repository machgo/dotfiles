# Environment
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export EDITOR=nvim
export VISUAL=nvim
export CLICOLOR=1

typeset -U path
path=("$HOME/.local/bin" $path)

# History
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
mkdir -p "${HISTFILE:h}"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_SAVE_NO_DUPS SHARE_HISTORY

# Shell options
setopt AUTO_CD INTERACTIVE_COMMENTS PROMPT_SUBST

# Keybindings
bindkey -e

# Completion
[[ -d "$HOME/.docker/completions" ]] && fpath=("$HOME/.docker/completions" $fpath)
ZCOMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
mkdir -p "${ZCOMPDUMP:h}"
zmodload zsh/complist
autoload -Uz compinit
compinit -d "$ZCOMPDUMP"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
bindkey '^[[Z' reverse-menu-complete
bindkey -M menuselect '^[[Z' reverse-menu-complete

# Prompt with native git branch info
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
PROMPT='%F{blue}%~%f%F{yellow}${vcs_info_msg_0_}%f %(?.%F{green}.%F{red})%#%f '

# Aliases
alias ll='ls -lh'
alias la='ls -lha'
alias g='git'
alias lg='lazygit'
alias v='nvim'
alias k='kubectl'

# Tools
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[kubectl] )) && source <(kubectl completion zsh)
if (( $+commands[fzf] )); then
    export FZF_DEFAULT_OPTS="--color=base16"
    (( $+commands[bat] )) && export FZF_CTRL_T_OPTS="--preview '[ -d {} ] && ls -lh {} || bat -n --color=always --line-range=:500 {}'"
    source <(fzf --zsh)
fi

# Local machine overrides
if [[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/local.zsh" ]]; then
    source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/local.zsh"
fi
