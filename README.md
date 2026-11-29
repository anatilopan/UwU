# Customization of different apps and envs

## OhMyPosh

`joe_omp.json` (config format version 3), linked to `~/.config/oh-my-posh/joe_omp.json`.
Needs a Nerd Font (`./install.sh --fonts`).

## Nvim

`neovim_init.lua` + `neovim_lua/` (lazy.nvim). Needs Neovim 0.12+, `tree-sitter-cli` and a C
compiler for the treesitter parsers. Language servers (lua_ls, pyright, marksman, jsonls) and
`stylua` are installed by Mason on first start; plugins always track their latest versions
(`lazy-lock.json` is deliberately not kept).

### Keymap reference

`nvim-keymaps/index.html` lists every mapping (mine, plugins, Neovim defaults) with a search
bar, styled like [maw](https://joe.aphios.ro). Plain HTML + vanilla JS, no dependencies,
works from `file://`. After changing mappings, regenerate the data and open it:

```bash
nvim --headless -c "luafile nvim-keymaps/generate.lua" && xdg-open nvim-keymaps/index.html
```

`generate.lua` starts Neovim with this config, opens a Python file (LSP), Neo-tree and
Telescope to capture their buffer mappings, and writes `keymaps.js`.
Fonts: Andada Pro, Source Sans 3, Source Code Pro (SIL OFL, licences in `nvim-keymaps/fonts/`).



## Setup

```bash
./install.sh            # links + tool report
./install.sh --all      # also --fonts, --flatpaks, --kde
```

Links everything below into the home directory (existing files are moved to
`<name>.bak.<timestamp>`), creates an empty local `aliases.sh` if missing, and
lists missing tools with the install command for the detected package manager
(dnf, apt, pacman, zypper). Safe to re-run.

| Repo | Linked to |
|---|---|
| `bash/bashrc` | `~/.bashrc` |
| `bash/bashrc.d/` | `~/.bashrc.d` |
| `bash/inputrc` | `~/.inputrc` |
| `git/gitconfig` | `~/.gitconfig` |
| `neovim_init.lua` | `~/.config/nvim/init.lua` |
| `neovim_lua/` | `~/.config/nvim/lua` |
| `joe_omp.json` | `~/.config/oh-my-posh/joe_omp.json` |
| `btop/btop.conf` | `~/.config/btop/btop.conf` |
| `niri/config.kdl` | `~/.config/niri/config.kdl` |
| `waybar/` | `~/.config/waybar` |
| `fuzzel/fuzzel.ini` | `~/.config/fuzzel/fuzzel.ini` |
| `mako/config` | `~/.config/mako/config` |
| `swaylock/config` | `~/.config/swaylock/config` |

Tools: `oh-my-posh`, `fzf`, `zoxide`, `bat`, `eza`, `fd`, `tealdeer`, `neovim` (0.12+),
`tree-sitter-cli`, `gcc`, `pyenv`, cargo, `wl-clipboard` (Wayland) or `xclip` (X11).
On Debian/Ubuntu, `batcat`/`fdfind` get `bat`/`fd` links in `~/.local/bin`.

Optional steps:

- `--fonts`: FiraMono and GeistMono Nerd Fonts into `~/.local/share/fonts` (Konsole uses FiraMono)
- `--flatpaks`: apps from `flatpaks.txt`, installed per user from Flathub
- `--aur`: on Arch, installs `paru` if missing, then the packages in `aur.txt` (oh-my-posh, jetbrains-toolbox, teamviewer)
- `--kde`: KDE Plasma settings from `kde/home/`, **copied** (KDE rewrites its files and would
  replace a symlink); log out and back in afterwards

### Snapshot

`./snapshot.sh` goes the other way: it refreshes `flatpaks.txt` and `kde/home/` from the running
system (global shortcuts, kwin, colours/fonts, mouse/touchpad/tablet, keyboard layouts, Konsole).
The panel layout is not saved: it is tied to screen IDs. The repo is public, so check `git diff`
before committing.

### Moving to a new system

Not in the repo, carry these over by hand:

- [ ] `bash/bashrc.d/aliases.sh` (gitignored, personal paths)
- [ ] `~/.gitconfig.local`, if used
- [ ] `~/.ssh/` — keys **and** `config` (host names, kept out of this public repo)
- [ ] GPG keys: `gpg --export-secret-keys --armor > keys.asc`
- [ ] KeePassXC database (in Nextcloud) and the YubiKey setup
- [ ] Run `./snapshot.sh` one last time and commit

## Desktop: niri

Scrolling tiling Wayland compositor, with KDE Plasma installed alongside as a fallback session
(TeamViewer/AnyDesk and the Wacom settings GUI work better there). Pick the session on the
login screen. Everything uses Catppuccin Mocha and FiraMono Nerd Font, like Neovim.

| Part | Tool | Config |
|---|---|---|
| Compositor | niri | `niri/config.kdl` (check with `niri validate`) |
| Bar | waybar | `waybar/config.jsonc`, `waybar/style.css` |
| Launcher | fuzzel | `fuzzel/fuzzel.ini` |
| Notifications | mako | `mako/config` |
| Lock / idle | swaylock, swayidle | `swaylock/config`; lock after 10 min, screens off after 15 |
| Wallpaper | swaybg | KDE's wallpaper, solid colour if missing |
| X11 apps | xwayland-satellite | started by niri automatically |

```bash
sudo dnf install niri waybar fuzzel mako swaylock swayidle swaybg xwayland-satellite brightnessctl
sudo pacman -S   niri waybar fuzzel mako swaylock swayidle swaybg xwayland-satellite brightnessctl
```

Keys (`Mod` = Super; `Mod+Shift+/` lists them all). KDE shortcuts kept where niri has an equivalent:

| Keys | Action |
|---|---|
| `Mod+Return`, `Ctrl+Alt+T` | Konsole |
| `Mod+Space`, `Mod+D`, `Alt+Space` | fuzzel |
| `Mod+E` | Dolphin |
| `Mod+L` | lock |
| `Mod+W`, `Mod+O` | overview |
| `Mod+Q`, `Alt+F4` | close window |
| `Mod+←/→` | focus column; `Mod+Ctrl+←/→` moves it |
| `Mod+↑/↓` | focus window, then workspace; `Mod+Ctrl+↑/↓` moves it |
| `Mod+1..9`, `Ctrl+F1..F4` | workspace; `Mod+Ctrl+1..9` moves the column there |
| `Mod+Shift+←/→` | column to the other monitor |
| `Mod+R`, `Mod+F`, `Mod+Shift+F` | cycle width (⅓ ½ ⅔), maximize, fullscreen |
| `Mod+[`, `Mod+]` | pull a window into / push it out of the column |
| `Mod+T`, `Mod+V` | tabbed column, floating |
| `Mod+Alt+K` | next keyboard layout (us, jp, ro) |
| `Print`, `Ctrl+Print`, `Alt+Print` | screenshot area / screen / window |
| `Ctrl+Alt+Del`, `Mod+Shift+E` | log out |

Not carried over from KDE: Wacom pad button mapping and the pen's tablet area (niri only maps
the pen to `DP-3`), night colour (add `wlsunset` or `gammastep` if wanted).

## Arch install notes

- Follow the [Installation guide](https://wiki.archlinux.org/title/Installation_guide) by hand
  (`archinstall` is quicker, but you learn less)
- btrfs with `snapper` + `snap-pac`: a snapshot before every `pacman` transaction, rollback if an
  update breaks something
- Before big updates, read [archlinux.org/news](https://archlinux.org/news/)
- Desktop: `sudo pacman -S plasma-meta sddm konsole dolphin` and the niri line above, then
  `sudo systemctl enable sddm`; SDDM lists both sessions
- Then: clone this repo, `./install.sh --all`, log in to niri

## Bash

- `aliases.sh`: clipboard, project shortcuts, `..`, `cat` -> bat. Not tracked: it holds personal paths, so create it locally
- `functions.sh`: `beep`, `reload`, `mkcd`, `extract`
- `history.sh`: large deduplicated history, Up/Down prefix search
- `options.sh`: `autocd`, `cdspell`, `globstar`
- `tools.sh`: fzf key bindings (using fd when installed), eza as `ls`/`ll`/`lt` with a plain `ls` fallback. zoxide is initialised at the end of `bashrc`, after the prompt
- `inputrc`: case-insensitive Tab completion, matches listed on the first Tab, coloured

## Git

`git/gitconfig`: identity, `push.autoSetupRemote`, `pull.rebase`, `rebase.autoStash`,
`fetch.prune`, `rerere`, `diff.colorMoved`, aliases `git st` and `git lg`.
Machine-specific settings go in `~/.gitconfig.local` (included, not tracked).
