#!/usr/bin/env bash

# Parse active Sway config (supports optional inline comments like `# Description` at end of line)
swaymsg -t get_config -r | jq -r '.config' | awk '
/^[[:space:]]*bindsym/ {
    line = $0
    sub(/^[[:space:]]*bindsym[[:space:]]+/, "", line)

    # Strip flags like --locked, --release, --to-code, --inhibited
    while (line ~ /^--[a-zA-Z0-9_-]+[[:space:]]+/) {
        sub(/^--[a-zA-Z0-9_-]+[[:space:]]+/, "", line)
    }

    # Split key combo (first token) from the rest of the command
    match(line, /^[^[:space:]]+/)
    key = substr(line, RSTART, RLENGTH)
    rest = substr(line, RSTART + RLENGTH)
    sub(/^[[:space:]]+/, "", rest)

    # Format cleanly for Wofi
    printf "%-28s  →  %s\n", key, rest
}' | wofi --dmenu --prompt "Keybindings" --width 850 --height 500 --cache-file /dev/null
