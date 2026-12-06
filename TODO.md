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
- [x] foot colors: `foot/sakura-noir.ini` included from foot.ini, alpha 0.92, font size 10
- [x] fuzzel: Sakura Noir, 1px border radius 4, foot as terminal
- [x] mako: Sakura Noir, border by urgency (low surface2, normal pink, high red + sticky)
- [ ] waybar (modules + style.css), style urgent workspaces red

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

- [ ] `pavucontrol`: opened from the volume module
- [x] `nmtui`: ships with networkmanager
- [ ] `bluetui`: bluetooth pairing

### Nice to have

- [ ] `swayosd`: volume / brightness popup
- [ ] `wlsunset`: night light
- [ ] `cliphist`: clipboard history through fuzzel

## CLI tools (used by bashrc)

- [ ] `bat`, `eza`, `tldr`, `btop`
- [ ] `oh-my-posh-bin` (AUR)

## Later

- [ ] Port Sakura Noir to other devices: Windows Terminal, Termux (Android), Mint terminal, VS Code
- [ ] Go through `flatpaks.txt`, keep what's still needed
- [ ] Backups
- [ ] Clean up Fedora leftovers in the repo (konsole, dnf paths in install.sh)
