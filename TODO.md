# Arch TODO

Moving the desktop from Fedora to Arch. niri is the main session, KDE Plasma the backup.
DIY shell: waybar + fuzzel + mako + the sway tools. One color scheme everywhere: Catppuccin Mocha.

## Desktop setup

- [x] systemd-boot entry registered in efibootmgr
- [x] niri input: `us,ro(std)` layouts, Mod+Alt+K to switch, touchpad tap / natural scroll / dwt / flat accel
- [ ] Japanese input: fcitx5 + Mozc (`environment.d/im.conf`, needs a reboot)
- [ ] niri layout: gaps 12, mauve focus ring 2px, shadows, prefer-no-csd, corner radius 8
- [ ] niri keybinds + autostart
- [ ] foot colors
- [ ] fuzzel
- [ ] mako
- [ ] waybar (modules + style.css)

## Missing shell parts

### Essentials (with the keybinds/autostart step)

- [ ] `swaybg`: wallpaper, falls back to `#1e1e2e`
- [ ] `swaylock`: reuse `swaylock/config`, switch font to JetBrainsMono Nerd Font
- [ ] `swayidle`: lock at 10 min, monitors off at 15 min, lock before sleep
- [ ] `brightnessctl`: brightness keys
- [ ] `wl-clipboard`: wl-copy / wl-paste
- [ ] polkit agent: `polkit-kde-agent` is installed, start it from niri
- [ ] screenshots: built into niri, set `screenshot-path`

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

- [ ] Go through `flatpaks.txt`, keep what's still needed
- [ ] Backups
- [ ] Clean up Fedora leftovers in the repo (konsole, dnf paths in install.sh)
