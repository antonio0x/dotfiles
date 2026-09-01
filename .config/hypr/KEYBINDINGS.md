# Keybindings

Two engines share this keyboard. HyDE's binds load first, from
`~/.local/share/hypr/lua/key_binds.lua`; the ones in `~/.config/hypr/hyprland.lua`
load after and win any key they both claim.

**207 binds live.** 97 come from HyDE, 36 of those are overridden here, and the
rest of the file is this machine's own. `SUPER + /` opens HyDE's own hint
overlay, which reads the running config — trust it over this page when they
disagree.

Regenerate the counts with `hyprctl -j binds | jq length`.

---

## 1. Hyprland — the keys you actually press

### Launch

| Keys | Action | From |
|---|---|---|
| `SUPER + Return` | Terminal (ghostty) | yours |
| `SUPER + T` | Terminal (HyDE's default app) | HyDE |
| `SUPER + W` | Browser (brave-origin) | yours |
| `SUPER + E` | File manager (dolphin) | yours |
| `SUPER + R` | Launcher (walker) | yours |
| `SUPER + O` | Obsidian | yours |
| `SUPER + SHIFT + M` | Music player (ncmpcpp + cava, floating) | yours |
| `SUPER + ALT + T` | Dropdown terminal (pypr) | HyDE |
| `CTRL + SHIFT + ESCAPE` | System monitor | HyDE |

### Window state

| Keys | Action | From |
|---|---|---|
| `SUPER + C` | Close window | yours |
| `SUPER + Q` / `ALT + F4` | Close window | HyDE |
| `SUPER + ALT + F4` | Kill window | HyDE |
| `SUPER + F` | Fullscreen | yours |
| `SUPER + SHIFT + F` | Maximize (keeps the bar and gaps) | yours |
| `SHIFT + F11` | Cycle fullscreen modes | HyDE |
| `SUPER + V` | Toggle floating | yours |
| `SUPER + P` | Pseudo-tile | yours |
| `SUPER + I` | Toggle split direction (dwindle) | yours |
| `SUPER + SHIFT + P` | Pin a floating window across workspaces | yours |
| `SUPER + G` | Toggle group | HyDE |
| `SUPER + CTRL + H/L` | Previous / next window in the group | HyDE |
| `SUPER + Z` | Hold to move the window with the mouse | HyDE |

### Focus and movement

| Keys | Action | From |
|---|---|---|
| `SUPER + H/J/K/L` | Focus left/down/up/right | yours |
| `SUPER + arrows` | Same, on the arrow keys | HyDE |
| `SUPER + SHIFT + H/J/K` | Move the window left/down/up | yours |
| `SUPER + SHIFT + CTRL + arrows` | Move the window | HyDE |
| `SUPER + SHIFT + arrows` | Resize the window | HyDE |
| `SUPER + Tab` | Focus the previous window | yours |
| `ALT + Tab` / `ALT + SHIFT + Tab` | alt-tab switcher | HyDE |
| `SUPER + drag LMB` | Move window | yours |
| `SUPER + drag RMB` | Resize window | yours |

### Workspaces

| Keys | Action | From |
|---|---|---|
| `SUPER + 1..0` | Go to workspace 1–10 | yours |
| `SUPER + SHIFT + 1..0` | Send the window to workspace 1–10 | yours |
| `SUPER + CTRL + Left/Right` | Previous / next workspace | HyDE |
| `SUPER + CTRL + Down` | Nearest empty workspace | HyDE |
| `SUPER + S` | Toggle the `magic` scratchpad | yours |
| `SUPER + SHIFT + S` | Send the window to the scratchpad | yours |
| `SUPER + ALT + S` | Send it there silently | HyDE |
| `SUPER + scroll` | Walk through workspaces | yours |

### `manage` submap — `SUPER + A`

Single letters, no modifier, while the submap is active. The bar shows the
submap name. Exits: `escape`, `q`, `Return`.

| Keys | Action |
|---|---|
| `h/j/k/l` or arrows | Resize (repeats while held) |
| `SHIFT + h/j/k/l` | Move the window through the tree |
| `f` | Toggle floating |

### Pickers

| Keys | Action | From |
|---|---|---|
| `SUPER + SHIFT + Return` | Window switcher (walker) | yours |
| `SUPER + SHIFT + V` | Clipboard history (cliphist) | yours |
| `SUPER + SHIFT + E` | Symbols and emoji (walker) | yours |
| `SUPER + SHIFT + B` | Bluetooth devices (walker) | yours |
| `SUPER + SHIFT + C` | Screen colour picker | yours |
| `SUPER + comma` | Emoji picker (rofi) | HyDE |
| `SUPER + period` | Glyph picker (rofi) | HyDE |
| `SUPER + SHIFT + slash` | Web search (rofi) | HyDE |
| `SUPER + SHIFT + A` | Choose which rofi launcher to use | HyDE |
| `SUPER + slash` | **Keybinding hint — the live cheatsheet** | HyDE |

### Theming — all HyDE

Every one of these was handed over when the `theme` script stopped writing to
`hyprland.lua`. The script still exists; it just has no key.

| Keys | Action |
|---|---|
| `SUPER + SHIFT + T` | Select a theme |
| `SUPER + SHIFT + W` | Select a wallpaper |
| `SUPER + ALT + Left/Right` | Previous / next wallpaper |
| `SUPER + ALT + Up/Down` | Next / previous waybar layout |
| `SUPER + SHIFT + R` | Wallbash mode selector |
| `SUPER + SHIFT + Y` | Select animations |
| `SUPER + SHIFT + U` | Select the hyprlock layout |

### System

| Keys | Action | From |
|---|---|---|
| `SUPER + SPACE` | Cycle keyboard layout (us ↔ latam) | yours |
| `SUPER + B` | Show/hide waybar (`waybar-toggle`) | yours |
| `SUPER + CTRL + B` | Hide waybar (HyDE's own) | HyDE |
| `SUPER + N` | Night mode toggle | yours |
| `SUPER + SHIFT + L` | Lock the session | yours |
| `SUPER + X` / `SUPER + SHIFT + Q` | Power menu | yours |
| `SUPER + Delete` | Exit the Hyprland session | HyDE |
| `CTRL + ALT + Delete` | Logout menu | HyDE |
| `SUPER + ALT + G` | Game mode workflow | HyDE |

### Notifications (dunst)

| Keys | Action |
|---|---|
| `SUPER + SHIFT + N` | Pop the last notification back up |
| `SUPER + CTRL + N` | Close all notifications |
| `SUPER + ALT + N` | Do not disturb (toggle) |

### Screenshots

| Keys | Action | From |
|---|---|---|
| `Print` | Flameshot GUI (annotate) | yours |
| `SHIFT + Print` | Full screen → `~/Pictures/Screenshots` | yours |
| `SUPER + Print` | Region → clipboard (grim/slurp) | yours |
| `SUPER + SHIFT + Print` | Window → clipboard | yours |
| `CTRL + Print` | Whole screen → clipboard | yours |
| `SUPER + ALT + P` | Print the focused monitor | HyDE |
| `SUPER + CTRL + P` | Freeze the screen, then snip | HyDE |
| `SUPER + CTRL + S` | OCR scanner — snip text and copy it | HyDE |

### Laptop keys

Volume, mic mute and brightness go through `wpctl` / `brightnessctl`, media keys
through `playerctl`. All ten are this machine's, all bound `locked = true`, so
they keep working on the lock screen. `F10`/`F11`/`F12` are HyDE's mute and
volume for keyboards without the XF86 keys.

---

## What HyDE does that you no longer see

36 of HyDE's binds lose their key here. Every one has an equivalent — this is
the map, so nothing reads as missing:

| HyDE wanted | You have instead |
|---|---|
| `SUPER + A` app finder | `SUPER + R` walker |
| `SUPER + B` browser | `SUPER + W` |
| `SUPER + C` text editor | `SUPER + C` closes the window |
| `SUPER + K` keyboard layout | `SUPER + SPACE` |
| `SUPER + L` lock | `SUPER + SHIFT + L` |
| `SUPER + P` partial screenshot | `SUPER + Print` |
| `SUPER + SHIFT + P` colour picker | `SUPER + SHIFT + C` |
| `SUPER + Tab` rofi window switcher | `SUPER + SHIFT + Return` |
| `SUPER + SHIFT + K` calculator | walker's `=` prefix |
| `SUPER + SHIFT + E` file finder | walker's `/` prefix |
| `SUPER + V` clipboard | `SUPER + SHIFT + V` |

---

## 2. Ghostty — `~/.config/ghostty/config`

`alt` for splits, `ctrl+shift` for resizing. Every surface starts herdr.
Transparency is the compositor's now: this file is opaque and the window rule in
`hyprland.lua` sets the single value.

| Keys | Action |
|---|---|
| `alt + v` | Split right |
| `alt + d` | Split down |
| `alt + h/j/k/l` | Walk between splits |
| `ctrl+shift + h/j/k/l` | Resize the split |
| `ctrl+alt + k` | Clear the screen |
| `alt + s` | Dump the screen to a file and paste its path |
| `shift + enter` | Send a literal newline |

---

## 3. herdr — `~/.config/herdr/config.toml`

Prefix `ctrl+a`, then the key.

| Keys | Action |
|---|---|
| `prefix + shift + 1..9` | Switch workspace |
| `prefix + alt + 1..9` | Focus an agent |
| `prefix + shift + h/l` | Previous / next workspace |
| `prefix + tab` | Last pane |
| `prefix + n` or `ctrl+alt+]` | Next tab |
| `prefix + shift + o` | Open a worktree |
| `prefix + alt + d` | Remove a worktree |
| `prefix + alt + g` | lazygit in a pane |
| `prefix + alt + w` | Claude Code on the work account |

---

## 4. Zellij — `~/.config/zellij/config.kdl`

Starts **locked**: nothing fires until you unlock, which keeps the multiplexer
out of Neovim's way.

| Keys | Action |
|---|---|
| `ctrl + g` | Lock / unlock |
| `ctrl + p` | Pane mode |
| `ctrl + t` | Tab mode |
| `ctrl + n` | Resize mode |
| `ctrl + h` | Move mode |
| `ctrl + s` | Scroll and search |
| `ctrl + o` | Session mode |
| `ctrl + b` | tmux-compat mode |
| `ctrl + q` | Quit |

Inside pane mode: `h/j/k/l` focus, `n` new, `d` down, `r` right, `s` stacked,
`f` fullscreen, `w` floating, `x` close.

---

## 5. Neovim — `~/.config/nvim/lua/config/keymaps.lua`

LazyVim defaults plus the maps below. `ctrl + hjkl` hands off to **tmux** panes
at the edges — not zellij, and not herdr.

| Keys | Action |
|---|---|
| `ctrl + h/j/k/l` | Navigate splits, then tmux panes |
| `ctrl + \` | Last active pane |
| `ctrl + s` | Save |
| `ctrl + c` | Escape from any mode |
| `ctrl + b` (insert) | Delete to end of word |
| `-` | Open the parent directory (Oil) |
| `<leader>bq` | Close every buffer but this one |
| `<leader>sg` / `<leader>sG` | Grep the visual selection (cwd / git root) |
| `<leader>co` | LazyDocker in a floating buffer |
| `<leader>uk` | Screenkey |
| `<leader>o…` | Obsidian: `c` check, `t` template, `o` open, `b` backlinks, `l` links, `n` new, `s` search, `q` quick switch |

---

## 6. Walker — `~/.config/walker/config.toml`

`SUPER + R`, then a prefix as the first character.

| Prefix | Provider |
|---|---|
| `;` | Provider list |
| `>` | Runner |
| `/` | Files |
| `.` | Symbols and emoji |
| `!` | To-do |
| `%` | Bookmarks |
| `=` | Calculator |
| `@` | Web search |
| `:` | Clipboard |
| `$` | Windows |

---

## 7. Waybar — mouse, not keyboard

HyDE owns the bar now. The layout is `hyprdots/01`, one instance across both
monitors (`"output": ["*"]`), switchable with `SUPER + ALT + Up/Down`.

Left: CPU, RAM, idle inhibitor, clock. Centre: workspaces and window title.
Right: backlight, network, volume, microphone, keyboard layout, tray,
bluetooth, battery, then HyDE's wallpaper / theme / bar-layout / clipboard /
menu / power buttons.

Two traps worth remembering:

- `config.jsonc` and `style.css` are **generated**. Edit `user-style.css`
  instead; it is imported last and is the only one tracked in git.
- The layout stylesheets reach their rules through a relative
  `@import "defaults.css"`, and GTK resolves that against the working directory
  of the process. A waybar started from the wrong directory drops the import
  with no error and renders an empty bar. `waybar-toggle` cds first for exactly
  this reason.

---

## 8. Fish

`fish_vi_key_bindings` over the emacs defaults, starting in insert mode: the
emacs bindings stay available where vi mode leaves a gap.
