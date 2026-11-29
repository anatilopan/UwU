#!/usr/bin/env bash
# Copy the settings that can't be symlinked from this system into the repo:
# the Flatpak app list and selected KDE Plasma settings.
# The opposite direction is ./install.sh --flatpaks --kde.
# Review `git diff` afterwards: the repo is public.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- Flatpaks ----------------------------------------------------------------

if command -v flatpak &>/dev/null; then
    {
        echo "# Flatpak apps (from Flathub), restored by ./install.sh --flatpaks"
        echo "# Regenerate with ./snapshot.sh"
        flatpak list --app --columns=application | sort -u
    } > "$repo/flatpaks.txt"
    echo "saved   flatpaks.txt ($(grep -vc '^#' "$repo/flatpaks.txt") apps)"
fi

# --- KDE Plasma --------------------------------------------------------------

# Paths relative to $HOME. Left out on purpose: the panel/desktop layout
# (plasma-org.kde.plasma.desktop-appletsrc), which is tied to screen IDs and
# breaks easily on another machine.
kde_files=(
    .config/kdeglobals            # colours, fonts, icon theme, single/double click
    .config/kglobalshortcutsrc    # global shortcuts
    .config/kwinrc                # window manager: desktops, effects, night colour
    .config/kcminputrc            # mouse, touchpad and tablet settings
    .config/kxkbrc                # keyboard layouts
    .config/konsolerc
    .local/share/konsole/Default.profile
)

if [[ ${XDG_CURRENT_DESKTOP:-} == *KDE* ]]; then
    for rel in "${kde_files[@]}"; do
        src="$HOME/$rel" dest="$repo/kde/home/$rel"
        [[ -f $src ]] || { echo "skip    ~/$rel (not found)"; continue; }
        mkdir -p "$(dirname "$dest")"
        if [[ $rel == .config/kwinrc ]]; then
            # Drop the per-screen tiling layouts: dozens of UUID sections, useless elsewhere
            awk '/^\[/ { skip = /^\[Tiling\]/ } !skip' "$src" > "$dest"
        else
            cp "$src" "$dest"
        fi
        echo "saved   ~/$rel"
    done
else
    echo "skip    KDE settings (not running KDE Plasma)"
fi
