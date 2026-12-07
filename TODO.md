# Arch TODO

Moving the desktop from Fedora to Arch. niri is the main session, KDE Plasma the backup.
DIY shell: waybar + fuzzel + mako + the sway tools. One color scheme everywhere: Sakura Noir (`theme/palette.json`).
Every use of a color is logged in `theme/USAGE.md`.

## Desktop setup

- [x] Theme: Sakura Noir palette (`theme/`)
- [x] systemd-boot entry registered in efibootmgr
- [x] niri input: `us,ro(std)` layouts, Mod+Alt+K to switch, touchpad tap / natural scroll / dwt / flat accel
- [x] Japanese input: fcitx5 + Mozc (`environment.d/im.conf`), Ctrl+Space toggles
- [x] niri layout: gaps 12, focus ring off, 1px border (pink / surface2 / red urgent), prefer-no-csd, corner radius 4
  - [ ] maybe later: shadow
- [x] Wallpaper: swaybg, image in `~/Pictures/Wallpapers/current.jpg`, started from niri
- [x] niri keybinds + autostart
  - [x] autostart: swaybg, polkit agent, hotkey popup skipped
  - [x] lock screen + idle: hyprlock via `loginctl lock-session`, swayidle, `lock-bg` rebuilds the lock image only when needed
  - [x] own keybinds: Ctrl+Alt+T foot, Mod+E dolphin, Alt+F4 close; vim H/J/K/L kept, lock on Super+Alt+L
- [x] foot colors: `foot/sakura-noir.ini` included from foot.ini, alpha 0.92, font size 10, pink visual bell, padding 4x4
- [x] fuzzel: Sakura Noir, 1px border radius 4, foot as terminal, `dpi-aware=no` (same size on laptop and monitor)
- [x] mako: Sakura Noir, border by urgency (low surface2, normal pink, high red + sticky)
- [x] waybar: floating, Sakura Noir, urgent workspaces red, hover calendar, click actions (pavucontrol, nmtui, bluetui, btop)
  - [x] vertical bar on the left: Arch start menu, workspaces, open-windows drawer, clock along the spine, tools drawer (screenshot, clipboard, emoji, tray, stats), volume / wifi / battery / power always visible; everything centered (measured)
  - [x] `waybar/menu.sh`: start, power, screenshot, clipboard (cliphist), emoji (rofimoji) menus in fuzzel; Mod+Alt+V / E / P, Shift+Print
- [x] Alt+Tab: niri's built-in recent-windows switcher, pink highlight
- [x] Login screen: SDDM theme `sddm/sakura-noir` (same look as hyprlock, session switch, power buttons), copied to `/usr/share/sddm/themes`, set in `/etc/sddm.conf.d/theme.conf`
  - [ ] re-copy after a wallpaper change (the background is `~/.cache/hyprlock/lock.png`)

- [x] Cursor: Bibata Modern Classic (AUR `bibata-cursor-theme-bin`) in niri `cursor {}`, gsettings, `kcminputrc`, SDDM
- [x] Boot screen: Plymouth theme `plymouth/sakura-noir` (cherry blossom, progress line), `plymouth` hook, `quiet splash`, boot menu hidden (`timeout 0`, hold Space)
- [x] After-login splash: `niri/splash.py` (lock image, clock, date, filling line, fade out), first in niri autostart

## Missing shell parts

### Essentials (with the keybinds/autostart step)

- [x] `swaybg`: wallpaper, falls back to `#16131F`
- [x] `swaylock`: `swaylock/config` recolored to Sakura Noir, JetBrainsMono Nerd Font, symlinked (kept as fallback)
- [x] `hyprlock`: main lock screen, `hyprlock/hyprlock.conf` + `hyprlock/lock-bg.sh` (sharp wallpaper, blurred band, clock, date, password box)
- [x] `swayidle`: lock at 10 min, monitors off at 15 min, lock before sleep
- [x] `brightnessctl`: brightness keys (already bound in the stock config)
- [x] `wl-clipboard`: wl-copy / wl-paste
- [x] polkit agent: `plasma-polkit-agent.service` started from niri
- [x] screenshots: built into niri, saved to `~/Pictures/Screenshots`

### Bar helpers (with waybar)

- [x] `pavucontrol`: opened from the volume module
- [x] `nmtui`: ships with networkmanager, `nmtui connect` from the network module
- [x] `bluetui`: bluetooth pairing
- [x] `btop`: opened from the CPU / RAM modules

### Nice to have

- [x] `swayosd`: volume / brightness popup
  - [x] install `swayosd`
  - [x] start `swayosd-server` from niri
  - [x] point the XF86 volume / brightness keys at `swayosd-client` (brightness: brightnessctl + popup, no `video` group needed)
  - [x] style it in Sakura Noir, log colors in `theme/USAGE.md`
- [x] `wlsunset`: night light
  - [x] install `wlsunset`
  - [x] fixed times, warm 20:00-07:00 (no location in a public repo)
  - [x] start it from niri (`menu.sh nightlight on`)
  - [x] waybar toggle in the drawer (moon on, sun off)
- [x] `cliphist`: clipboard history through fuzzel (`menu.sh clipboard`, Mod+Alt+V)
- [ ] display switch like Windows (Super+P / Fn+F8, `menu.sh display`)
  - [x] laptop only / duplicate / extend / second screen only in fuzzel
  - [ ] test with the Dell monitor plugged in
  - [ ] install `wl-mirror` for duplicate

## Shell and CLI tools

- [x] Install the tools: `bat`, `eza`, `tealdeer`, `bash-completion`
- [x] Bash config from the repo: `bashrc` adapted for Arch, `~/.bashrc`, `~/.bashrc.d`, `~/.inputrc` linked; yazi `y()` moved to `tools.sh`, `j` loaded from the local `aliases.sh`
- [x] oh-my-posh prompt: `oh-my-posh-bin` (AUR), `joe_omp.json` recolored to Sakura Noir and linked
- [ ] Themes for terminal apps
  - [x] bat: `BAT_THEME=ansi` (follows the foot colors), colored man pages
  - [x] btop: `btop/themes/sakura-noir.theme`, `btop.conf` and theme linked
  - [x] Neovim: Sakura Noir through catppuccin's `color_overrides`
    - [x] palette mapped in `neovim_lua/plugins/catppuccin.lua`
    - [x] link the config, first start installs the plugins
    - [x] needs `tree-sitter-cli` (parsers), `npm` and `unzip` (mason: pyright, jsonls, stylua)
    - [x] `:checkhealth mason`: only warnings for runtimes no server here uses
  - [ ] yazi: Sakura Noir flavor (optional)

## Desktop polish

- [ ] niri shadow (optional)
- [x] GTK / Qt apps: `kde/SakuraNoir.colors` (KDE scheme from the palette), `environment.d/qt.conf` (KDE platform theme on niri), breeze-dark icons, `color-scheme prefer-dark` for portal/GTK4/browsers
  - [ ] GTK colors: log into Plasma once, System Settings > Colors > Sakura Noir > Apply (writes `~/.config/gtk-{3,4}.0/colors.css`)
  - [ ] check Dolphin, pavucontrol, Floorp after re-login; tweak header/button shades if needed
- [ ] Better wallpaper: landscape, 1920x1080 or larger

## Repo

- [x] Move the live configs into the repo and link them back: `niri/config.kdl` (replaced the Fedora one), `foot/foot.ini`, `environment.d/im.conf`, `systemd/user/pam-kwallet-init.service`; all listed in `install.sh` links
  - [ ] Wacom tablet: the Fedora config mapped it to `DP-3` (`input > tablet > map-to-output`), add it back if the tablet is used
- [ ] Clean up Fedora leftovers (konsole, dnf paths in `install.sh`)
- [ ] Update `README.md` for Arch
- [ ] Merge `arch` into `master` when it's stable

## Fixes to undo later

- [ ] fuzzel broke when resvg went 0.50 -> 0.51 (fuzzel not rebuilt yet): resvg downgraded from the cache; add `IgnorePkg = resvg` to `/etc/pacman.conf`, remove it once fuzzel is newer than 1.15.0-4

## Later

- [ ] Port Sakura Noir to other devices
  - [ ] Windows Terminal: color scheme JSON
  - [ ] Termux (Android): `colors.properties`
  - [ ] Mint: terminal profile
  - [ ] VS Code: color theme
- [ ] Flatpaks
  - [ ] go through `flatpaks.txt`, keep what's still needed
  - [ ] add the Flathub remote, install the keepers
- [ ] Backups
  - [ ] decide what to back up (home, configs; dotfiles are already in git)
  - [ ] pick a tool (restic or borg) and a target (external disk, Nextcloud)
  - [ ] schedule it with a systemd timer
  - [ ] test a restore
