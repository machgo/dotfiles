#!/bin/sh
set -eu

repo=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)
config=${XDG_CONFIG_HOME:-"$HOME/.config"}
status=0

link_config() {
    source_path="$repo/$1"
    target=$2

    if [ -L "$target" ] && [ "$target" -ef "$source_path" ]; then
        return
    fi
    # Migrate only broken links created before the global rules were renamed.
    if [ "$1" = global-agents.md ] && [ -L "$target" ] && [ ! -e "$target" ] &&
        [ "$(readlink "$target")" = "$repo/AGENTS.md" ]; then
        unlink "$target"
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
link_config tmux.conf "$config/tmux/tmux.conf"
link_config global-agents.md "${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
link_config global-agents.md "$HOME/.gemini/AGENTS.md"
exit "$status"
