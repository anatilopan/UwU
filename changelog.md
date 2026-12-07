# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `waybar/menu.sh display`: display switch like Windows on Super+P (Fn+F8 on the Latitude) and XF86Display: laptop only, duplicate (wl-mirror), extend, second screen only;
- `swayosd/`: volume and brightness popup in Sakura Noir (thin pink line like the splash screens); volume and mic keys go through `swayosd-client`, brightness keys through `brightness.sh` (brightnessctl, then the popup); server started from niri;
- `waybar/`: night light toggle in the drawer (`menu.sh nightlight`, wlsunset warm from 20:00 to 07:00, started from niri); start menu button is now a cherry blossom (`waybar/sakura.png`) instead of the Arch logo;
- `plymouth/sakura-noir/`: Plymouth boot and resume splash: pink cherry blossom (`sakura.svg`), progress line, messages and password prompt in the palette;
- `niri/splash.py`: after-login splash on every monitor (GTK layer shell): lock image, clock and date like the login screen, a pink line filling up, fades out after 2 s;
- `kde/SakuraNoir.colors`: KDE color scheme generated from `theme/palette.json` (pink selection, `base` windows, `mantle` views), used by Qt apps in both sessions and turned into GTK colors by Plasma;
- `environment.d/qt.conf`: Qt apps on niri use the KDE platform theme, so they follow `kdeglobals` like in Plasma;
- `foot/foot.ini`, `environment.d/im.conf` (fcitx5 for Japanese input), `systemd/user/pam-kwallet-init.service` (unlocks KWallet on niri, so apps using the secret service stay signed in): moved from the live system into the repo;
- `btop/themes/sakura-noir.theme`: btop theme in Sakura Noir (load graphs green -> yellow -> red, box borders like niri);
- `waybar/menu.sh`: start menu, power, screenshot, clipboard history (cliphist) and emoji (rofimoji) menus in fuzzel; risky power actions ask first;
- `sddm/sakura-noir/`: SDDM login theme in Sakura Noir, same layout and background as the hyprlock lock screen; click the session name to switch between niri and Plasma; suspend, reboot and power off buttons;
- `niri/config.kdl`: niri config (KDE layouts, flat mouse, tablet on `DP-3`, KDE-like shortcuts, waybar/mako/swaybg/swayidle/polkit at startup, rounded corners, Catppuccin focus ring), validated with `niri validate`;
- `waybar/`: bar with niri workspaces, window title, clock, keyboard layout, volume, network, battery, tray;
- `fuzzel/fuzzel.ini`, `mako/config`, `swaylock/config`: launcher, notifications and lock screen in Catppuccin Mocha;
- `install.sh`: links for the niri desktop configs, checks for its tools; `--aur` installs `paru` and the packages in `aur.txt` on Arch;
- `aur.txt`: oh-my-posh-bin, jetbrains-toolbox, teamviewer;
- `README.md`: niri section with key table, Arch install notes;
- `install.sh`: detects the package manager (dnf, apt, pacman, zypper) and prints the install command with that distro's package names; install hints for tools no distro packages (oh-my-posh, pyenv, tree-sitter on apt/zypper, cargo);
- `install.sh`: links `bat`/`fd` to Debian's `batcat`/`fdfind` in `~/.local/bin`; warns when Neovim is older than 0.12; checks `git`, `curl`, the clipboard tool and `fontconfig`;
- `install.sh --fonts`: downloads the FiraMono and GeistMono Nerd Fonts into `~/.local/share/fonts` when missing (presence is always reported);
- `install.sh --flatpaks`: installs the apps in `flatpaks.txt` from Flathub; `--kde`: copies `kde/home/` into the home directory (with backups); `--all`, `--help`;
- `snapshot.sh`: saves the Flatpak app list to `flatpaks.txt` and selected KDE Plasma settings (global shortcuts, kwin without per-screen tiling, colours/fonts, input, keyboard layouts, Konsole profile) to `kde/home/`;
- `flatpaks.txt`, `kde/home/`: first snapshot;
- `btop/btop.conf`: btop settings, linked to `~/.config/btop/btop.conf`;
- `install.sh`: links `joe_omp.json` to `~/.config/oh-my-posh/joe_omp.json`;
- `neovim_lua/plugins/lsp-config.lua`: mason-tool-installer, installs `stylua` on first start;
- `bashrc.d/tools.sh`: clipboard aliases `c`/`v` using `wl-copy`/`wl-paste` on Wayland, `xclip` on X11;
- `README.md`: moving-to-a-new-system checklist (files that must be carried over by hand);
- `nvim-keymaps/`: searchable HTML reference of every Neovim mapping (mine, plugins, defaults) in the maw style; `generate.lua` collects them from the live config into `keymaps.js`; maw fonts with their OFL licences;
- `install.sh`: links all configs into the home directory (backing up what is in the way), creates a local `aliases.sh`, lists missing tools with the `dnf install` command;
- `bash/inputrc`: case-insensitive Tab completion, `-`/`_` treated alike, matches listed on the first Tab, coloured matches;
- `git/gitconfig`: global git config with `push.autoSetupRemote`, `pull.rebase`, `rebase.autoStash`, `fetch.prune`, `rerere`, `diff.colorMoved`, `st` and `lg` aliases, and an include for `~/.gitconfig.local`;
- `bashrc.d/tools.sh`: fd as the fzf file/dir source, eza as `ls`, `ll`, `lt` (plain `ls -lah` fallback for `ll`);
- `install.sh`: Neovim links (`neovim_init.lua`, `neovim_lua/` -> `~/.config/nvim`);
- `bashrc`: startup warning listing missing tools (pyenv, oh-my-posh, zoxide, fzf, bat, cargo) and a missing `aliases.sh`;
- `bash/bashrc` and `bash/bashrc.d/`: Bash configuration, symlinked to `~/.bashrc` and `~/.bashrc.d`;
- `bashrc`: zoxide initialised after the prompt so its hook is not overwritten;
- `bashrc.d/functions.sh`: `beep` (count and delay in any order), `mkcd`, `extract`;
- `bashrc.d/history.sh`: 100k/200k history size, deduplication, timestamps, Up/Down prefix search;
- `bashrc.d/options.sh`: `autocd`, `cdspell`, `globstar`;
- `bashrc.d/tools.sh`: fzf key bindings;
- `bashrc.d/aliases.sh`: `ll`, `..`, `...`, `cat` -> `bat`;
- `README.md`: Bash section with setup instructions;
- `changelog.md`;
- `.gitignore`: `bash/bashrc.d/aliases.sh` kept out of the repo (personal paths)

### Changed

- `neovim_lua/plugins/catppuccin.lua`: Neovim in Sakura Noir, catppuccin's mocha palette replaced through `color_overrides` (keywords pink, plugins follow);
- `neovim_lua/plugins/neo-tree.lua`: no `image.nvim` (needs luarocks to build, foot has no kitty image protocol), `P` previews text only;
- `waybar/style.css`: drawer arrows, start menu button and the lines between entries centered on the bar (same 5px gap on both sides of every line);
- `niri/config.kdl`: splash first in autostart, Bibata Modern Classic cursor;
- `install.sh`: link for `session-splash`;
- `niri/config.kdl`: Arch version replaces the Fedora one: `us,ro` layouts with Mod+Alt+K, fcitx5, gaps 8 and 1px Sakura Noir border, hyprlock via `loginctl lock-session` + swayidle, `lock-bg`, cliphist, menu keybinds (Mod+Alt+V/E/P, Shift+Print), Alt+Tab switcher with pink highlight, monitor `output` blocks;
- `install.sh`: links for the btop theme, foot, hyprlock, `lock-bg`, `environment.d` and the KWallet user service;
- `waybar/`: vertical bar on the left (8px from the edges like niri gaps): Arch start-menu button, workspaces, click-to-open drawers for open windows and for tools/stats/tray, clock written along the bar, volume/wifi/battery/power always visible, value under each icon; JetBrains Mono Nerd Font Propo so icons center; window title removed;
- `btop/btop.conf`: Sakura Noir theme, terminal background shows through;
- `foot/sakura-noir.ini`: visual bell flashes pink instead of yellow;
- `fuzzel/fuzzel.ini`: `dpi-aware=no`, same size on the laptop panel and the external monitor;
- `bash/bashrc`: Arch version: stops early for non-interactive shells, no Fedora `/etc/bashrc`, PATH folders only when they exist, plain Sakura Noir prompt until oh-my-posh is installed, shorter missing-tools warning;
- `bash/bashrc.d/tools.sh`: `BAT_THEME=ansi`, colored man pages through bat, yazi `y` wrapper (cd to the folder yazi quits in);
- `joe_omp.json`: Catppuccin colors replaced with Sakura Noir;
- `waybar/`: floating bar in Sakura Noir; calendar tooltip on the clock (scroll for months, right click for year view); idle inhibitor, CPU, memory, bluetooth and power profile modules; click actions (pavucontrol, `nmtui`, `bluetui`, `btop`);
- `theme/USAGE.md`: waybar colors logged;
- `TODO.md`: remaining Arch steps split into sub-steps;
- `bashrc`: oh-my-posh config loaded from `~/.config/oh-my-posh/joe_omp.json`, so the repo can live anywhere;
- `README.md`: setup for any distro, optional install steps, `snapshot.sh`, Mason tools installed automatically;
- `neovim_lua/plugins/lsp-config.lua`, `telescope.lua`, `neo-tree.lua`: `desc` on every mapping;
- `neovim_lua/plugins/treesitter.lua`: moved to the nvim-treesitter `main` branch API (the `nvim-treesitter.configs` module no longer exists); highlighting and indentation enabled per buffer, missing parsers installed on demand; `bash` and `json` parsers added;
- `neovim_lua/plugins/lsp-config.lua`: `require("lspconfig").x.setup()` replaced by `vim.lsp.config("*")` with mason-lspconfig enabling installed servers; `vim.diagnostic.goto_prev/next` replaced by `vim.diagnostic.jump`;
- `neovim_lua/plugins/telescope.lua`: `0.1.5` -> `^0.2.0` (older versions call removed nvim-treesitter modules);
- `neovim_init.lua`: `vim.loop` -> `vim.uv`;
- `install.sh`: checks for `tree-sitter` and `gcc`;
- `README.md`: Nvim requirements and one-line `dnf install`;
- `ll`: moved from `aliases.sh` (untracked) to `tools.sh` so it exists on every machine;
- `bashrc`: missing-tools warning points to `install.sh`;
- `README.md`: Setup section with the link table, Git section;
- `joe_omp.json`: migrated to oh-my-posh config format version 3 (key order, `cache_duration` per segment); prompt unchanged;
- `bashrc`: pyenv and cargo only initialised when installed, oh-my-posh config path uses `$HOME`, so the config loads on machines without them;
- `bashrc.d/functions.sh`: `reload` moved here from `aliases.sh`

### Removed

- `bashrc.d/aliases.sh` (untracked): `xclip`-only clipboard aliases, now in `tools.sh`; hardcoded `/home/joe` replaced by `$HOME`;
- `neovim_lua/plugins/lsp-config.lua`: `gr` (references), which delayed Neovim's built-in `grr`/`grn`/`gra`/`gri`/`grt`; use `grr` instead;
- `bashrc.d/aliases.sh`: duplicate clipboard aliases `cs` and `vs`
