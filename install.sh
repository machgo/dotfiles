#!/bin/sh
set -eu

repo=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)
config=${XDG_CONFIG_HOME:-"$HOME/.config"}
rules=codex-rules/global-agents.md
status=0

link_config() {
    source_path="$repo/$1"
    target=$2

    if [ -L "$target" ] && [ "$target" -ef "$source_path" ]; then
        return
    fi
    # Migrate only broken links to previous locations of the global rules.
    if [ "$1" = "$rules" ] && [ -L "$target" ] && [ ! -e "$target" ]; then
        case "$(readlink "$target")" in
            "$repo/AGENTS.md"|"$repo/global-agents.md") unlink "$target" ;;
        esac
    fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        printf 'Skipping existing path: %s\n' "$target" >&2
        status=1
        return
    fi
    mkdir -p "$(dirname "$target")"
    ln -s "$source_path" "$target"
    printf '%s -> %s\n' "$target" "$source_path"
}

link_config nvim "$config/nvim"
link_config config.ghostty "$config/ghostty/config.ghostty"
link_config config.mise.toml "$config/mise/config.toml"
link_config tmux.conf "$config/tmux/tmux.conf"
link_config zshrc "$HOME/.zshrc"
link_config "$rules" "$HOME/.codex/AGENTS.md"
link_config "$rules" "$HOME/.gemini/AGENTS.md"
exit "$status"
