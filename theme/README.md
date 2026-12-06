# Sakura Noir

Dark theme built from a five-color cherry blossom palette. `palette.json` is the single
source of truth: every app config (niri, foot, waybar, fuzzel, mako, swaylock, Windows
Terminal, Termux, ...) takes its colors from here.

![palette](palette.png)

## Core palette

| Name | Hex | Role |
|---|---|---|
| Back in Black | `#16131F` | `base`: main background |
| Funkie Friday | `#4A3F4B` | `surface2`: selection, inactive borders |
| Moonscape | `#806C79` | `overlay`: muted text, comments |
| Decanting | `#C1A0AC` | `subtext`: secondary text |
| Mountain Heather | `#F0D9E4` | `text`: main foreground |

`crust`, `mantle`, `surface0` and `surface1` are darker or in-between steps of the same hue.
`subtext` doubles as the highlight for selected entries, with dark text on top (surface1 5.7:1, crust 8.3:1).

## Accents

Pastel colors added for terminals and status colors, tuned to the same softness.
Every accent has a contrast ratio of at least 7:1 on `base` (WCAG AAA). `overlay` is 3.8:1,
so use it only for muted text, never for body text.

| Accent | Hex | Use |
|---|---|---|
| pink | `#E8A6C8` | main accent: focus ring, cursor, active workspace |
| red | `#E8899E` | errors, urgent |
| orange | `#EBAA8A` | warnings |
| yellow | `#E9CC9C` | |
| green | `#A9C48F` | success |
| cyan | `#94CCC8` | |
| blue | `#9AAEE0` | links, info |
| lavender | `#C3A8E6` | |

The `ansi` block in `palette.json` maps these onto the 16 terminal colors.
