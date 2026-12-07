# Where each color is used

Every place a Sakura Noir color is set, grouped by color. To change a tint:
edit `palette.json`, then update each location listed under that color.

Locations name the setting rather than a line number, since line numbers shift.
To find every use of a color across configs:

```bash
grep -rniF 'E8A6C8' ~/.config/{niri,foot,waybar,fuzzel,mako,swaylock,hypr} ~/Projects/Git/UwU/{hyprlock,sddm,btop,plymouth,niri,swayosd,neovim_lua,joe_omp.json}
```

Neovim (`neovim_lua/plugins/catppuccin.lua`) uses every color once, in catppuccin's
`color_overrides` table: catppuccin's names map to the palette there (comments say which),
so it isn't repeated in the tables below.

Plymouth scripts use 0..1 floats (`#16131F` = 0.086, 0.075, 0.122), so search those by name.
Some apps write colors without `#` (foot, swaylock) or with an alpha suffix
(`RRGGBBAA`), so search for the six hex digits only.

## Base

### crust `#0C0A11`
| File | Setting | Purpose |
|---|---|---|
| `hyprlock/lock-bg.sh` | `LINE_COLOR` | dark lines on the lock band edges |
| `fuzzel/fuzzel.ini` | `selection-match` | matched letters in the highlighted entry |
| `joe_omp.json` | path `folder_separator_icon` | separators between folders |

### mantle `#110E18`
_not used yet_

### base `#16131F`
| File | Setting | Purpose |
|---|---|---|
| `swayosd/style.css` | `window#osd` background (92%) | popup background |
| `niri/config.kdl` | `spawn-sh-at-startup` (swaybg `-c`) | wallpaper fallback if the image is missing |
| `swaylock/config` | `color`, `inside-*-color` | lock screen background and ring center |
| `hypr/hyprlock.conf` | `background > color`, `input-field > inner_color` (`CC` alpha) | lock fallback background, password box fill |
| `hyprlock/lock-bg.sh` | `TINT` (25%) | tint inside the blurred lock band |
| `foot/sakura-noir.ini` | `background`, text part of `cursor`, `jump-labels`, `scrollback-indicator`, `search-box-*` | terminal background, text on colored boxes |
| `fuzzel/fuzzel.ini` | `background` (`eb` alpha) | launcher background |
| `mako/config` | `background-color` (`eb` alpha) | notification background |
| `waybar/style.css` | `window#waybar` background (92%), tooltip, text on active/urgent workspace | bar background |
| `waybar/config.jsonc` | `clock > calendar > format > today` (text) | today's date in the calendar |
| `sddm/sakura-noir/Main.qml` | `c.base`, `c.boxFill` (`CC` alpha) | fallback background, password box fill |
| `btop/themes/sakura-noir.theme` | `main_bg` (unused, `theme_background = false`) | btop background |
| `plymouth/sakura-noir/sakura-noir.script` | `SetBackgroundTopColor/BottomColor` (as 0..1 floats) | boot screen background |
| `niri/splash.py` | `window` background | splash fallback background |

### surface0 `#241E2C`
_not used yet_

### surface1 `#342B38`
| File | Setting | Purpose |
|---|---|---|
| `foot/sakura-noir.ini` | `regular0` | ANSI black |
| `fuzzel/fuzzel.ini` | `selection-text` | text of the highlighted entry |
| `waybar/style.css` | `#workspaces button:hover` color | text on hovered workspace |
| `joe_omp.json` | path, executiontime, session background; edge glyphs | prompt bands |
| `btop/themes/sakura-noir.theme` | `meter_bg` | empty part of meters |

### surface2 `#4A3F4B`
| File | Setting | Purpose |
|---|---|---|
| `swayosd/style.css` | `window#osd` border, `trough` | popup border, empty part of the line |
| `niri/config.kdl` | `layout > border > inactive-color` | border of unfocused windows |
| `niri/config.kdl` | `layout > focus-ring > inactive-color` | focus ring on other monitors (ring is off) |
| `foot/sakura-noir.ini` | `selection-background` | selected text |
| `mako/config` | `progress-color`, `[urgency=low] border-color` | progress bar, low-urgency border |
| `waybar/style.css` | `window#waybar` and tooltip border | bar border |
| `joe_omp.json` | git background | git band |
| `waybar/style.css` | rules between entries (60%) | lines between bar entries |
| `btop/themes/sakura-noir.theme` | `selected_bg`, `*_box`, `div_line`, `free/cached/available_start` | selected row, box borders, low end of memory gradients |
| `plymouth/sakura-noir/` images | `track.png` | boot progress track |
| `niri/splash.py` | `progressbar trough` | splash progress track |

### overlay `#806C79`
| File | Setting | Purpose |
|---|---|---|
| `hypr/hyprlock.conf` | `placeholder_text` | password placeholder |
| `foot/sakura-noir.ini` | `bright0` | ANSI bright black (comments, autosuggestions) |
| `fuzzel/fuzzel.ini` | `placeholder`, `counter` | placeholder text, match counter |
| `waybar/style.css` | inactive workspaces, muted/offline/bluetooth off | dimmed modules |
| `waybar/config.jsonc` | `clock > calendar > format > weeks` | week numbers |
| `sddm/sakura-noir/Main.qml` | `c.overlay` | password placeholder |
| `waybar/style.css` | `#custom-tray-toggle`, `#custom-windows-toggle` | drawer arrows |
| `btop/themes/sakura-noir.theme` | `inactive_fg` | inactive text |

### subtext `#C1A0AC`
| File | Setting | Purpose |
|---|---|---|
| `foot/sakura-noir.ini` | `regular7` | ANSI white |
| `fuzzel/fuzzel.ini` | `selection` | highlighted entry |
| `mako/config` | `[urgency=low] text-color` | low-urgency text |
| `waybar/style.css` | `#workspaces button:hover` background | workspace hover |
| `waybar/config.jsonc` | `clock > calendar > format > weekdays` | weekday names |
| `sddm/sakura-noir/Main.qml` | `c.subtext` | user, session and power icons |
| `waybar/style.css` | `#taskbar button:hover` (25%) | hovered window icon |
| `btop/themes/sakura-noir.theme` | `graph_text` | text on graphs |
| `plymouth/sakura-noir/sakura-noir.script` | `message_callback` | boot messages (fsck etc.) |

### text `#F0D9E4`
| File | Setting | Purpose |
|---|---|---|
| `swaylock/config` | `text-color`, `text-clear-color`, `text-ver-color`, `layout-text-color` | lock screen text, keyboard layout label |
| `hypr/hyprlock.conf` | clock, date and layout labels, `input-field > font_color` | clock, date, keyboard layout, password dots |
| `foot/sakura-noir.ini` | `foreground`, `selection-foreground`, `bright7` | terminal text, ANSI bright white |
| `fuzzel/fuzzel.ini` | `text`, `input` | entries, typed text |
| `mako/config` | `text-color` | notification text |
| `waybar/style.css` | `window#waybar` color, tooltip label | bar text |
| `waybar/config.jsonc` | `clock > calendar > format > days` | calendar days |
| `sddm/sakura-noir/Main.qml` | `c.text` | clock, date, password dots, keyboard layout |
| `btop/themes/sakura-noir.theme` | `main_fg`, `title`, `selected_fg` | btop text |
| `plymouth/sakura-noir/sakura-noir.script` | `display_password_callback` | password prompt |
| `niri/splash.py` | `label` color | splash clock and date |
| `swayosd/style.css` | `label` | popup percentage |

## Accents
| `joe_omp.json` | git, executiontime foreground | branch, timer |

### pink `#E8A6C8`
| File | Setting | Purpose |
|---|---|---|
| `niri/config.kdl` | `layout > border > active-color` | border of the focused window |
| `niri/config.kdl` | `layout > focus-ring > active-color` | focus ring (ring is off) |
| `swaylock/config` | `ring-color` | lock ring, idle |
| `hypr/hyprlock.conf` | `input-field > outer_color` | password box outline, idle |
| `foot/sakura-noir.ini` | `cursor` (cursor part), `regular5`, `flash` (30%) | cursor, ANSI magenta, visual bell |
| `fuzzel/fuzzel.ini` | `prompt`, `match`, `border` | prompt, matched letters, border |
| `mako/config` | `border-color` | normal notification border |
| `waybar/style.css` | active workspace, idle inhibitor on, bluetooth connected | accents |
| `waybar/config.jsonc` | `clock > calendar > format > months`, `today` (background) | month title, today's date |
| `sddm/sakura-noir/Main.qml` | `c.pink` | password box outline, hover on session and icons |
| `joe_omp.json` | os foreground | Arch icon |
| `waybar/style.css` | arrow, tool and night light hover, `#taskbar button.active` (25%) | hovers, focused window icon |
| `waybar/sakura.png` | `sakura.svg` petals (stamens red) | start menu button |
| `btop/themes/sakura-noir.theme` | `hi_fg`, `upload_end` | shortcut letters, upload graph top |
| `niri/config.kdl` | `recent-windows > highlight > active-color` | Alt+Tab selection |
| `plymouth/sakura-noir/` images | `sakura.svg` petals -> `logo.png`, `fill.png` | boot blossom, progress fill |
| `niri/splash.py` | `progressbar progress` | splash progress fill |
| `swayosd/style.css` | `image`, `progress` | popup icon, volume / brightness fill |

### red `#E8899E`
| File | Setting | Purpose |
|---|---|---|
| `niri/config.kdl` | `layout > border > urgent-color` | border of windows asking for attention |
| `swaylock/config` | `ring-wrong-color`, `bs-hl-color`, `text-wrong-color` | wrong password, backspace |
| `hypr/hyprlock.conf` | `input-field > fail_color`, `fail_text` | wrong password |
| `foot/sakura-noir.ini` | `regular1`, `search-box-no-match` | ANSI red, search with no match |
| `mako/config` | `[urgency=high] border-color` | critical notification border |
| `waybar/style.css` | urgent workspace, battery critical | alerts |
| `sddm/sakura-noir/Main.qml` | `c.red` | wrong password, power off hover |
| `joe_omp.json` | status (exit code > 0), root | failed command, root ⚡ |
| `waybar/style.css` | `#custom-power:hover` | power button hover |
| `btop/themes/sakura-noir.theme` | `cpu_end`, `process_end`, `temp_end`, `used_end` | high load / hot / memory full |
| `niri/config.kdl` | `recent-windows > highlight > urgent-color` | Alt+Tab urgent windows |
| `plymouth/sakura-noir/` images | `sakura.svg` stamens | blossom center |

### orange `#EBAA8A`
| File | Setting | Purpose |
|---|---|---|
| `swaylock/config` | `ring-caps-lock-color` | Caps Lock on |
| `hypr/hyprlock.conf` | `input-field > capslock_color` | Caps Lock on |
| `waybar/style.css` | battery warning, performance profile | warnings |
| `waybar/style.css` | `#custom-nightlight.on` | night light on |
| `sddm/sakura-noir/Main.qml` | `c.orange` | Caps Lock on (outline and label) |
| `joe_omp.json` | git staging | staged changes |
| `btop/themes/sakura-noir.theme` | `used_start`, `upload_start` | memory used, upload graph |

### yellow `#E9CC9C`
| File | Setting | Purpose |
|---|---|---|
| `swaylock/config` | `ring-clear-color` | input cleared |
| `foot/sakura-noir.ini` | `regular3`, `jump-labels`, `search-box-match` | ANSI yellow, URL jump labels, search match |
| `btop/themes/sakura-noir.theme` | `cpu_mid`, `process_mid`, `temp_mid` | medium load |

### green `#A9C48F`
| File | Setting | Purpose |
|---|---|---|
| `swaylock/config` | `key-hl-color` | key press flash |
| `foot/sakura-noir.ini` | `regular2` | ANSI green |
| `waybar/style.css` | battery charging, power-saver profile | good states |
| `btop/themes/sakura-noir.theme` | `cpu_start`, `process_start`, `free_end` | low load, free memory |

### cyan `#94CCC8`
| File | Setting | Purpose |
|---|---|---|
| `foot/sakura-noir.ini` | `regular6` | ANSI cyan |
| `btop/themes/sakura-noir.theme` | `available_end` | available memory |

### blue `#9AAEE0`
| File | Setting | Purpose |
|---|---|---|
| `swaylock/config` | `ring-ver-color` | verifying password |
| `hypr/hyprlock.conf` | `input-field > check_color` | verifying password |
| `foot/sakura-noir.ini` | `regular4`, `urls`, `scrollback-indicator` | ANSI blue, links |
| `sddm/sakura-noir/Main.qml` | `c.blue` | checking password |
| `joe_omp.json` | path, session, time, status foreground | path, clock, prompt icon |
| `btop/themes/sakura-noir.theme` | `temp_start`, `cached_end`, `download_start` | cool, cached memory, download graph |

### lavender `#C3A8E6`
| File | Setting | Purpose |
|---|---|---|
| `btop/themes/sakura-noir.theme` | `proc_misc`, `download_end` | process extras, download graph top |

## Generated files

`kde/SakuraNoir.colors` (KDE / Qt, and GTK through Plasma) is built from `palette.json` by a short
script and uses most palette colors: windows `base`, views `mantle`, headers `mantle`, buttons `surface0`,
selection `pink` with `base` text, text `text` / `subtext`, links `blue` / `lavender`, states
`red` / `orange` / `green`. After a palette change, regenerate it rather than editing it by hand,
then run `plasma-apply-colorscheme SakuraNoir` (switch to another scheme first if it says nothing changed).

## Not from the palette

Colors still at an app default, to be replaced or kept on purpose.

| File | Setting | Value | Note |
|---|---|---|---|
| `niri/config.kdl` | `layout > shadow > color` | `#0007` | niri default, shadow is off |

waybar (`@define-color`) and the SDDM theme (`QtObject c`) define the palette once at the top, so a tint change there is one line. Qt writes alpha first: `#CC16131F`.

## Terminal-only shades

Used only as ANSI bright colors, defined in the `ansi` block of `palette.json`.

| Hex | File | Setting |
|---|---|---|
| `#F2A3B4` | `foot/sakura-noir.ini` | `bright1` |
| `#BDD4A6` | `foot/sakura-noir.ini` | `bright2` |
| `#F2DCB6` | `foot/sakura-noir.ini` | `bright3` |
| `#B3C3EA` | `foot/sakura-noir.ini` | `bright4` |
| `#F2C0DA` | `foot/sakura-noir.ini` | `bright5` |
| `#AEDBD7` | `foot/sakura-noir.ini` | `bright6` |
