#!/bin/bash
STATE_FILE="/tmp/display-mode"
EXTERNAL=$(hyprctl monitors -j | jq -r '.[].name' | grep -v "eDP-1" | head -1)

if [ -z "$EXTERNAL" ]; then exit 1; fi

if [ "$(cat $STATE_FILE 2>/dev/null)" = "mirror" ]; then
    hyprctl keyword monitor "eDP-1,preferred,0x0,1"
    hyprctl keyword monitor "$EXTERNAL,preferred,auto,1"
    echo "extend" > $STATE_FILE
else
    hyprctl keyword monitor "$EXTERNAL,preferred,0x0,1,mirror,eDP-1"
    echo "mirror" > $STATE_FILE
fi