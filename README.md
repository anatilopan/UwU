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

Tools: `oh-my-posh`, `fzf`, `zoxide`, `bat`, `eza`, `fd`, `tealdeer`, `neovim` (0.12+),
`tree-sitter-cli`, `gcc`, `pyenv`, cargo, `wl-clipboard` (Wayland) or `xclip` (X11).
On Debian/Ubuntu, `batcat`/`fdfind` get `bat`/`fd` links in `~/.local/bin`.

Optional steps:

- `--fonts`: FiraMono and GeistMono Nerd Fonts into `~/.local/share/fonts` (Konsole uses FiraMono)
- `--flatpaks`: apps from `flatpaks.txt`, installed per user from Flathub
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
