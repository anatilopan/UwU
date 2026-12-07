#!/usr/bin/env bash
# Brightness keys: brightnessctl changes the backlight (through logind, so no video group
# or udev rule is needed) and swayosd only shows the popup.
# Usage: brightness.sh +10%  |  brightness.sh 10%-
step=${1:?usage: brightness.sh +10% | 10%-}

max=$(brightnessctl -c backlight max)
# never go below 5% (same as min_brightness in config.toml), the screen would look off
brightnessctl -q -c backlight --min-value=$((max / 20)) set "$step"

IFS=, read -r _ _ cur pct _ < <(brightnessctl -m -c backlight)
swayosd-client --custom-icon display-brightness-symbolic \
    --custom-progress "$(awk "BEGIN { print $cur / $max }")" \
    --custom-progress-text "$pct"
