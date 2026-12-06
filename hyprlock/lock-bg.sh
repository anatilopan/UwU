#!/usr/bin/env bash
# Build the hyprlock background: the wallpaper stays sharp, with a blurred band
# across the middle of the screen and dark lines on its top and bottom edges.
#
# Only rebuilds when the wallpaper or this script changed since the last run,
# so it is cheap to call at every login.
#
# usage: lock-bg.sh [-f|--force] [wallpaper] [output]
set -euo pipefail

force=0
if [[ ${1:-} == -f || ${1:-} == --force ]]; then
    force=1
    shift
fi

src=${1:-$HOME/Pictures/Wallpapers/current.jpg}
out=${2:-$HOME/.cache/hyprlock/lock.png}
stamp=$out.stamp

W=1920 H=1080          # screen size in physical pixels
BAND=500               # band height
OFFSET=0               # move the band up (+) or down (-) from the screen center
BLUR=0x8               # blur strength (radius x sigma), bigger sigma = softer
TINT='#16131F'         # base: tint inside the band, helps text stand out
TINT_AMOUNT=25%
LINE=1                 # edge line thickness
LINE_COLOR='#0C0A11'   # crust

# Fingerprint of the inputs: wallpaper content + this script (holds all settings).
sig=$(cat "$src" "${BASH_SOURCE[0]}" | sha256sum | cut -d' ' -f1)

if (( ! force )) && [[ -f $out && -f $stamp && $(<"$stamp") == "$sig" ]]; then
    echo "up to date: $out"
    exit 0
fi

top=$(( (H - BAND) / 2 - OFFSET ))
bottom=$(( top + BAND - 1 ))

mkdir -p "$(dirname "$out")"
magick "$src" -resize "${W}x${H}^" -gravity center -extent "${W}x${H}" +repage \
    \( +clone -gravity northwest -virtual-pixel edge -blur "$BLUR" \
       -crop "${W}x${BAND}+0+${top}" +repage \
       -fill "$TINT" -colorize "$TINT_AMOUNT" \) \
    -gravity northwest -geometry "+0+${top}" -composite \
    -fill "$LINE_COLOR" \
    -draw "rectangle 0,${top} $((W - 1)),$((top + LINE - 1))" \
    -draw "rectangle 0,$((bottom - LINE + 1)) $((W - 1)),${bottom}" \
    "$out"

echo "$sig" > "$stamp"
echo "wrote $out"
