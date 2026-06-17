#!/bin/bash
SCREENSAVER_TIMEOUT=600
LOCK_TIMEOUT=602
HYPR_IDLE_CONF="$HOME/.config/hypr/hypridle.conf"

echo "Generating hypridle.conf in $HYPR_IDLE_CONF"

cat > "$HYPR_IDLE_CONF" << EOF
general {
    lock_cmd = omarchy-system-lock
    before_sleep_cmd = OMARCHY_LOCK_ONLY=true omarchy-system-lock
    after_sleep_cmd = sleep 1 && omarchy-system-wake
    inhibit_sleep = 3
}

listener {
    timeout = $SCREENSAVER_TIMEOUT
    on-timeout = pidof hyprlock || omarchy-launch-screensaver
}

listener {
    timeout = $LOCK_TIMEOUT
    on-timeout = omarchy-system-lock
    on-resume = omarchy-system-wake
}
EOF