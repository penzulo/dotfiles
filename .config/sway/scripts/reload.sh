#!/usr/bin/env bash
set -euo pipefail

# Validate SwayFX config syntax before reloading
if ! ERROR_OUT=$(sway -C 2>&1); then
    notify-send \
        -u critical \
        -i dialog-error \
        -h string:x-canonical-private-synchronous:sway-reload \
        "Sway Config Error" \
        "$ERROR_OUT"
    exit 1
fi

# Reload SwayFX, Waybar, and SwayNC together
swaymsg reload
swaync-client -R >/dev/null 2>&1 && swaync-client -rs >/dev/null 2>&1 || true

notify-send \
    -u low \
    -i preferences-system \
    -t 2500 \
    -h string:x-canonical-private-synchronous:sway-reload \
    "Environment Reloaded" \
    "SwayFX, Waybar & SwayNC updated"
