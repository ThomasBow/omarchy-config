#!/bin/bash




SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# bash "$SCRIPT_DIR/generate-configs.sh"

HYPR_CONF="$HOME/.config/hypr/hyprland.conf"

echo "Sourcing entrypoint... in $HYPR_CONF"

add_source_if_not_present() {
    local line="source = $1"
    grep -qxF "$line" "$HYPR_CONF" || echo "$line" >> "$HYPR_CONF"
}

add_source_if_not_present "$SCRIPT_DIR/entrypoint.conf"