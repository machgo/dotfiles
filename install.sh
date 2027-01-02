#!/bin/sh
set -eu

repo=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)
config=${XDG_CONFIG_HOME:-"$HOME/.config"}
rules=codex-rules/global-agents.md
conflict=0

can_migrate_rules_link() {
    [ "$1" = "$rules" ] && [ -L "$2" ] && [ ! -e "$2" ] || return 1
    case "$(readlink "$2")" in
        "$repo/AGENTS.md"|"$repo/global-agents.md") return 0 ;;
        *) return 1 ;;
    esac
}

check_target() {
    source_path="$repo/$1"
    target=$2

    if [ -L "$target" ] && [ "$target" -ef "$source_path" ]; then
        return
    fi
    if can_migrate_rules_link "$1" "$target"; then
        return
    fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        printf 'Conflict: existing path: %s\n' "$target" >&2
        conflict=1
    fi
}

link_config() {
    source_path="$repo/$1"
    target=$2

    if [ -L "$target" ] && [ "$target" -ef "$source_path" ]; then
        return
    fi
    if can_migrate_rules_link "$1" "$target"; then
        unlink "$target"
    fi
    mkdir -p "$(dirname "$target")"
    ln -s "$source_path" "$target"
    printf '%s -> %s\n' "$target" "$source_path"
}

for_each_link() {
    "$1" nvim "$config/nvim"
    "$1" config.ghostty "$config/ghostty/config.ghostty"
    "$1" config.git "$config/git/config"
    "$1" config.lazygit.yml "$config/lazygit/config.yml"
    "$1" config.mise.toml "$config/mise/config.toml"
    "$1" k9s/config.yaml "$config/k9s/config.yaml"
    "$1" tmux.conf "$config/tmux/tmux.conf"
    "$1" zshrc "$HOME/.zshrc"
    "$1" "$rules" "$HOME/.codex/AGENTS.md"
    "$1" "$rules" "$HOME/.gemini/AGENTS.md"
}

if [ -e "$HOME/.gitconfig" ] || [ -L "$HOME/.gitconfig" ]; then
    printf 'Conflict: %s exists; move local settings to %s/git/local first\n' "$HOME/.gitconfig" "$config" >&2
    conflict=1
fi

for_each_link check_target
if [ "$conflict" -ne 0 ]; then
    printf 'Aborting without changes.\n' >&2
    exit 1
fi

for_each_link link_config
