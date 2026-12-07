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
- [x] waybar: floating, Sakura Noir, urgent workspaces red, hover calendar, click actions (pavucontrol, nmtui, bluetui, btop)
- [x] Login screen: SDDM theme `sddm/sakura-noir` (same look as hyprlock, session switch, power buttons), copied to `/usr/share/sddm/themes`, set in `/etc/sddm.conf.d/theme.conf`
  - [ ] re-copy after a wallpaper change (the background is `~/.cache/hyprlock/lock.png`)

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

- [ ] `swayosd`: volume / brightness popup
  - [ ] install `swayosd`
  - [ ] start `swayosd-server` from niri
  - [ ] point the XF86 volume / brightness keys at `swayosd-client`
  - [ ] style it in Sakura Noir, log colors in `theme/USAGE.md`
- [ ] `wlsunset`: night light
  - [ ] install `wlsunset`
  - [ ] pick fixed times (`-S` / `-s`) or location (`-l` / `-L`)
  - [ ] start it from niri
  - [ ] optional: waybar toggle
- [ ] `cliphist`: clipboard history through fuzzel
  - [ ] install `cliphist`
  - [ ] start `wl-paste --watch cliphist store` from niri
  - [ ] keybind (Mod+V): `cliphist list | fuzzel --dmenu | cliphist decode | wl-copy`

## Shell and CLI tools

- [x] Install the tools: `bat`, `eza`, `tealdeer`, `bash-completion`
- [x] Bash config from the repo: `bashrc` adapted for Arch, `~/.bashrc`, `~/.bashrc.d`, `~/.inputrc` linked; yazi `y()` moved to `tools.sh`, `j` loaded from the local `aliases.sh`
- [x] oh-my-posh prompt: `oh-my-posh-bin` (AUR), `joe_omp.json` recolored to Sakura Noir and linked
- [ ] Themes for terminal apps
  - [x] bat: `BAT_THEME=ansi` (follows the foot colors), colored man pages
  - [ ] btop: Sakura Noir theme, update `btop/btop.conf`, link it
  - [ ] Neovim: port from Catppuccin to Sakura Noir, link the config
  - [ ] yazi: Sakura Noir flavor (optional)

## Desktop polish

- [ ] niri shadow (optional)
- [ ] GTK / Qt apps (dolphin, pavucontrol, ...): dark theme with the pink accent
- [ ] Better wallpaper: landscape, 1920x1080 or larger

## Repo

- [ ] Commit the waybar changes
- [ ] Move the live configs into the repo and link them back
  - [ ] `niri/config.kdl` (replace the Fedora one)
  - [ ] `foot/foot.ini`
  - [ ] `environment.d/im.conf`
  - [ ] `systemd/user/pam-kwallet-init.service` (unlocks KWallet on niri so Nextcloud stays signed in)
- [ ] Clean up Fedora leftovers (konsole, dnf paths in `install.sh`)
- [ ] Update `README.md` for Arch
- [ ] Merge `arch` into `master` when it's stable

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
