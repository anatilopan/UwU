#!/usr/bin/env bash
# Link the UwU configs into the home directory and report missing tools.
# Safe to re-run: correct links are left alone, anything else in the way
# is moved to <name>.bak.<timestamp> first.
#
# Optional steps:
#   --fonts     download the Nerd Fonts the terminal and prompt use
#   --flatpaks  install the apps listed in flatpaks.txt from Flathub
#   --kde       copy the KDE Plasma settings in kde/home/ into the home directory
#   --aur       Arch only: install paru (if missing) and the packages in aur.txt
#   --all       all of the above
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"

do_fonts=0 do_flatpaks=0 do_kde=0 do_aur=0
for arg in "$@"; do
    case $arg in
        --fonts)    do_fonts=1 ;;
        --flatpaks) do_flatpaks=1 ;;
        --kde)      do_kde=1 ;;
        --aur)      do_aur=1 ;;
        --all)      do_fonts=1 do_flatpaks=1 do_kde=1 do_aur=1 ;;
        -h|--help)  sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "install.sh: unknown option '$arg' (try --help)" >&2; exit 1 ;;
    esac
done

# Move whatever is at $1 out of the way, keeping it as a timestamped backup
backup() {
    if [[ -e "$1" || -L "$1" ]]; then
        mv "$1" "$1.bak.$stamp"
        echo "  backup  $1 -> $1.bak.$stamp"
    fi
}

# --- Links -------------------------------------------------------------------

# source (in repo)          target (in home)
links=(
    "bash/bashrc"           "$HOME/.bashrc"
    "bash/bashrc.d"         "$HOME/.bashrc.d"
    "bash/inputrc"          "$HOME/.inputrc"
    "git/gitconfig"         "$HOME/.gitconfig"
    "neovim_init.lua"       "$HOME/.config/nvim/init.lua"
    "neovim_lua"            "$HOME/.config/nvim/lua"
    "joe_omp.json"          "$HOME/.config/oh-my-posh/joe_omp.json"
    "btop/btop.conf"        "$HOME/.config/btop/btop.conf"
    "btop/themes/sakura-noir.theme" "$HOME/.config/btop/themes/sakura-noir.theme"
    "foot/foot.ini"         "$HOME/.config/foot/foot.ini"
    "foot/sakura-noir.ini"  "$HOME/.config/foot/sakura-noir.ini"
    "environment.d/im.conf" "$HOME/.config/environment.d/im.conf"
    "environment.d/qt.conf" "$HOME/.config/environment.d/qt.conf"
    # then: plasma-apply-colorscheme SakuraNoir, and pick it once in Plasma for GTK
    "kde/SakuraNoir.colors" "$HOME/.local/share/color-schemes/SakuraNoir.colors"
    # niri desktop
    "niri/config.kdl"       "$HOME/.config/niri/config.kdl"
    "waybar"                "$HOME/.config/waybar"
    "swayosd"               "$HOME/.config/swayosd"
    "fuzzel/fuzzel.ini"     "$HOME/.config/fuzzel/fuzzel.ini"
    "mako/config"           "$HOME/.config/mako/config"
    "swaylock/config"       "$HOME/.config/swaylock/config"
    "hyprlock/hyprlock.conf" "$HOME/.config/hypr/hyprlock.conf"
    "hyprlock/lock-bg.sh"   "$HOME/.local/bin/lock-bg"
    "niri/splash.py"        "$HOME/.local/bin/session-splash"
    # unlocks KWallet on niri; enable once: systemctl --user enable pam-kwallet-init.service
    "systemd/user/pam-kwallet-init.service" "$HOME/.config/systemd/user/pam-kwallet-init.service"
)

link() {
    local src="$1" dest="$2"
    if [[ "$(readlink "$dest" 2>/dev/null)" == "$src" ]]; then
        echo "  ok      $dest"
        return
    fi
    backup "$dest"
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "  linked  $dest -> $src"
}

echo "Links:"
for ((i = 0; i < ${#links[@]}; i += 2)); do
    link "$repo/${links[i]}" "${links[i+1]}"
done

# Debian/Ubuntu ship bat as `batcat` and fd as `fdfind`; give them their usual names
for pair in bat:batcat fd:fdfind; do
    name="${pair%%:*}" alt="${pair##*:}"
    if ! command -v "$name" &>/dev/null && command -v "$alt" &>/dev/null; then
        link "$(command -v "$alt")" "$HOME/.local/bin/$name"
    fi
done

# aliases.sh holds personal paths and is gitignored, so start one if missing
aliases="$repo/bash/bashrc.d/aliases.sh"
if [[ ! -f "$aliases" ]]; then
    printf '# Personal aliases (not tracked by git)\n' > "$aliases"
    echo "  created $aliases (empty, gitignored)"
fi

# --- Tools -------------------------------------------------------------------

# Pick the package manager; the package name for each tool depends on it
if   command -v dnf     &>/dev/null; then pm=dnf    install="sudo dnf install"
elif command -v apt-get &>/dev/null; then pm=apt    install="sudo apt install"
elif command -v pacman  &>/dev/null; then pm=pacman install="sudo pacman -S --needed"
elif command -v zypper  &>/dev/null; then pm=zypper install="sudo zypper install"
else                                      pm=""     install=""
fi

# Package for a command under the current package manager.
# Prints nothing when the tool is not packaged there (see hint() instead).
pkg_for() {
    case "$1:$pm" in
        fd:dnf|fd:apt)                   echo fd-find ;;
        fd:*)                            echo fd ;;
        tldr:*)                          echo tealdeer ;;
        nvim:*)                          echo neovim ;;
        tree-sitter:dnf|tree-sitter:pacman) echo tree-sitter-cli ;;
        tree-sitter:*)                   ;;
        wl-copy:*)                       echo wl-clipboard ;;
        fc-list:*)                       echo fontconfig ;;
        wpctl:*)                         echo wireplumber ;;
        oh-my-posh:pacman)               ;;
        oh-my-posh:*|pyenv:*)            ;;
        *)                               echo "$1" ;;
    esac
}

# Install instructions for tools that are not in the distro repositories
hint() {
    case $1 in
        oh-my-posh)  [[ $pm == pacman ]] && echo "./install.sh --aur   # oh-my-posh-bin" \
                         || echo "curl -s https://ohmyposh.dev/install.sh | bash -s" ;;
        pyenv)       echo "curl -fsSL https://pyenv.run | bash" ;;
        tree-sitter) echo "cargo install --locked tree-sitter-cli" ;;
    esac
}

# Clipboard: wl-clipboard on Wayland, xclip on X11
if [[ -n ${WAYLAND_DISPLAY:-} ]]; then clip=wl-copy; else clip=xclip; fi

tools=(oh-my-posh fzf zoxide bat eza fd tldr nvim tree-sitter gcc npm unzip pyenv git curl "$clip" fc-list)
# niri desktop: compositor, bar, launcher, notifications, lock/idle, wallpaper, X11 apps
tools+=(niri waybar fuzzel mako swaylock swayidle swaybg xwayland-satellite brightnessctl wpctl swayosd-server)

echo
echo "Tools (package manager: ${pm:-unknown}):"
missing_pkgs=() hints=()
for cmd in "${tools[@]}"; do
    if command -v "$cmd" &>/dev/null || [[ $cmd == pyenv && -x "$HOME/.pyenv/bin/pyenv" ]]; then
        echo "  ok      $cmd"
        continue
    fi
    echo "  missing $cmd"
    pkg="$(pkg_for "$cmd")"
    if [[ -n $pkg && -n $pm ]]; then
        missing_pkgs+=("$pkg")
    elif [[ -n "$(hint "$cmd")" ]]; then
        hints+=("$(hint "$cmd")")
    fi
done
[[ -f "$HOME/.cargo/env" ]] && echo "  ok      cargo" || hints+=("curl --proto '=https' -sSf https://sh.rustup.rs | sh   # cargo")

# The Neovim config needs 0.12+; stable distros (Debian, Ubuntu LTS) often ship older
if command -v nvim &>/dev/null; then
    nvim_ver="$(nvim --version | head -1 | grep -oE '[0-9]+\.[0-9]+' | head -1)"
    if (( ${nvim_ver%%.*} == 0 && ${nvim_ver##*.} < 12 )); then
        echo "  old     nvim $nvim_ver (needs 0.12+: use the AppImage or tarball from github.com/neovim/neovim/releases)"
    fi
fi

if (( ${#missing_pkgs[@]} )); then
    echo
    echo "Install with:  $install ${missing_pkgs[*]}"
fi
if (( ${#hints[@]} )); then
    echo
    echo "Not packaged here, install with:"
    printf '  %s\n' "${hints[@]}"
fi

# --- Fonts -------------------------------------------------------------------

# Nerd Fonts used by Konsole (FiraMono) and as a spare (GeistMono)
nerd_fonts=(FiraMono GeistMono)

echo
echo "Fonts:"
for font in "${nerd_fonts[@]}"; do
    if fc-list 2>/dev/null | grep -qi "${font}.*Nerd Font"; then
        echo "  ok      $font Nerd Font"
    elif (( do_fonts )); then
        dir="$HOME/.local/share/fonts/NerdFonts/$font"
        mkdir -p "$dir"
        curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/$font.tar.xz" \
            | tar -xJ -C "$dir"
        echo "  added   $font Nerd Font -> $dir"
        fonts_added=1
    else
        echo "  missing $font Nerd Font (run: ./install.sh --fonts)"
    fi
done
[[ -n ${fonts_added:-} ]] && fc-cache -f "$HOME/.local/share/fonts"

# --- AUR (Arch) ---------------------------------------------------------------

if (( do_aur )); then
    echo
    echo "AUR:"
    if [[ $pm != pacman ]]; then
        echo "  skip    not an Arch system"
    else
        if ! command -v paru &>/dev/null; then
            sudo pacman -S --needed --noconfirm base-devel git
            build="$(mktemp -d)"
            git clone --depth 1 https://aur.archlinux.org/paru-bin.git "$build/paru-bin"
            (cd "$build/paru-bin" && makepkg -si --noconfirm)
            rm -rf "$build"
        fi
        mapfile -t aur_pkgs < <(grep -v '^\s*\(#\|$\)' "$repo/aur.txt")
        paru -S --needed "${aur_pkgs[@]}"
    fi
fi

# --- Flatpaks ----------------------------------------------------------------

if (( do_flatpaks )); then
    echo
    echo "Flatpaks:"
    if ! command -v flatpak &>/dev/null; then
        echo "  missing flatpak (install it with the package manager first)"
    else
        flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        mapfile -t apps < <(grep -v '^\s*\(#\|$\)' "$repo/flatpaks.txt")
        flatpak install --user -y --noninteractive flathub "${apps[@]}"
    fi
fi

# --- KDE Plasma --------------------------------------------------------------

# Copied, not linked: KDE rewrites these files and would replace a symlink
if (( do_kde )); then
    echo
    echo "KDE Plasma:"
    while IFS= read -r -d '' src; do
        rel="${src#"$repo/kde/home/"}"
        dest="$HOME/$rel"
        if cmp -s "$src" "$dest"; then
            echo "  ok      $dest"
            continue
        fi
        backup "$dest"
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        echo "  copied  $dest"
    done < <(find "$repo/kde/home" -type f -print0)
    echo "  Log out and back in for Plasma to pick the settings up."
fi

echo
echo "Open a new terminal (or run: reload) to use the new config."
(( do_fonts && do_flatpaks && do_kde )) || echo "Optional steps: ./install.sh --fonts --flatpaks --kde --aur (or --all)"
