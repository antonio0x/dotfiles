# Sway keybindings

Reference for `~/.config/sway/config`, a port of the Hyprland setup
(see `../hypr/KEYBINDINGS.md`). `SUPER` is `Mod4`. Reload with `SUPER + SHIFT + R`;
check syntax with `sway --validate`.

## Apps

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal (ghostty) |
| `SUPER + R` | Launcher (`rofi -show drun`) |
| `SUPER + W` | Browser (brave-origin) |
| `SUPER + E` | File manager (dolphin) |
| `SUPER + O` | Obsidian |
| `SUPER + SHIFT + M` | Music player (`music`) |
| `SUPER + SHIFT + Return` | File browser (`rofi -show filebrowser`) |
| `SUPER + SHIFT + C` | Color picker |
| `SUPER + SHIFT + T` | Palettes and wallpapers, with previews (`sway-theme`) |
| `SUPER + SHIFT + V` | Clipboard history (cliphist + rofi) |

## Session

| Keys | Action |
|---|---|
| `SUPER + SHIFT + L` | Lock screen |
| `SUPER + SHIFT + R` | Reload Sway |
| `SUPER + SHIFT + Q` | Session menu (logout, suspend, reboot, power off) |
| `SUPER + B` | Toggle waybar |
| `SUPER + Space` | Toggle keyboard layout (us / latam) |
| `SUPER + N` | Toggle night mode |
| `SUPER + SHIFT + N` | Show last notification |
| `SUPER + CTRL + N` | Close all notifications |
| `SUPER + ALT + N` | Pause / resume notifications |

## Windows

| Keys | Action |
|---|---|
| `SUPER + C` | Close window |
| `SUPER + V` | Toggle floating |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + I` | Toggle split direction |
| `SUPER + SHIFT + P` | Toggle sticky |
| `SUPER + H / J / K / L` | Focus left / down / up / right |
| `SUPER + SHIFT + H / J / K` | Move window left / down / up |
| `SUPER + drag` | Move (left button) / resize (right button) floating window |
| `SUPER + S` | Show scratchpad |
| `SUPER + SHIFT + S` | Move window to scratchpad |

`SUPER + SHIFT + L` locks the screen, so there is no "move window right" bind
outside manage mode.

## Workspaces and monitors

Each monitor has its own workspaces 1-10 (`sway-ws`): the laptop uses Sway
workspaces 1-10, the external monitor 11-20, and waybar shows both as 1-10.

| Keys | Action |
|---|---|
| `SUPER + 1..0` | Go to workspace 1-10 of the focused monitor |
| `SUPER + SHIFT + 1..0` | Move window to workspace 1-10 of the focused monitor |
| `SUPER + Tab` | Previous workspace (back and forth) |
| `SUPER + .` | Focus the external monitor (above) |
| `SUPER + ,` | Focus the laptop monitor (below) |
| `SUPER + SHIFT + .` / `,` | Move window to the monitor above / below |
| `SUPER + scroll` | Previous / next workspace on this monitor |
| 3-finger swipe right / left | Previous / next workspace on this monitor |

Closing the lid with the external monitor connected turns the laptop panel off.

## Manage mode (`SUPER + A`)

| Keys | Action |
|---|---|
| `H / L` or `Left / Right` | Shrink / grow width by 40px |
| `K / J` or `Up / Down` | Shrink / grow height by 40px |
| `SHIFT + H / J / K / L` | Move window |
| `F` | Toggle floating |
| `Escape`, `Q`, `Return` | Back to default mode |

## Screenshots

Saved to `~/Pictures/Screenshots` and opened in satty (copies to the clipboard).

| Keys | Action |
|---|---|
| `Print` | Full screen (all monitors) |
| `SUPER + P` | Select a region |
| `SUPER + ALT + P` | Focused monitor |

## Media keys (also work while locked)

| Keys | Action |
|---|---|
| Volume up / down / mute | `osd volume up / down / mute` |
| Mic mute | `osd mic mute` |
| Brightness up / down | `osd brightness up / down` |
| Play, pause, next, previous | `playerctl` |

## Dependencies

Packages the binds call: `ghostty`, `rofi`, `waybar`, `dunst`, `swayidle`,
`swaylock`, `grim`, `slurp`, `satty`, `wl-clipboard`, `cliphist`,
`wl-clip-persist`, `jq`, `playerctl`, `brightnessctl`, `wireplumber` (`wpctl`),
`libnotify` (`notify-send`), `udiskie`, `polkit-gnome`. Scripts from
`~/.local/bin`: `sway-ws`, `sway-theme`, `osd`, `lock`, `night-mode`,
`keyboard-layout`, `waybar-toggle`, `color-picker`, `music`.

`fx.conf` holds SwayFX-only effects; on plain Sway, remove its `include` line
from `config`. The polkit agent path (`/usr/lib/polkit-gnome/...`) differs by
distribution.
