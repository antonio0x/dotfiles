# Keybindings

Every keyboard layer on this machine, in the order the keystroke travels:
Hyprland catches `SUPER` first, the terminal emulator catches `alt`, herdr
catches `ctrl+a`, and whatever runs inside the pane gets the rest.

Generated from the live configs. Rebuild the Hyprland half with
`hyprctl -j binds`.

---

## 1. Hyprland — `~/.config/hypr/hyprland.lua`

100 binds. `SUPER` is the modifier throughout.

### Launch

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal (ghostty) |
| `SUPER + W` | Browser (brave-origin) |
| `SUPER + E` | File manager (dolphin) |
| `SUPER + R` | Launcher (walker) |
| `SUPER + O` | Obsidian |
| `SUPER + SHIFT + M` | Music player (ncmpcpp + cava, floating) |

### Window state

| Keys | Action |
|---|---|
| `SUPER + C` | Close window |
| `SUPER + F` | Fullscreen |
| `SUPER + SHIFT + F` | Maximize (keeps waybar and gaps) |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Pseudo-tile |
| `SUPER + I` | Toggle split direction (dwindle) |
| `SUPER + SHIFT + P` | Pin a floating window across workspaces |

### Focus and movement

| Keys | Action |
|---|---|
| `SUPER + H/J/K/L` | Focus left/down/up/right |
| `SUPER + SHIFT + H/J/K` | Move window left/down/up |
| `SUPER + Tab` | Focus the previous window |
| `SUPER + drag LMB` | Move window |
| `SUPER + drag RMB` | Resize window |

`SUPER + SHIFT + L` is the lock, so "move right" lives in the `manage` submap
instead.

### Workspaces

| Keys | Action |
|---|---|
| `SUPER + 1..0` | Go to workspace 1–10 |
| `SUPER + SHIFT + 1..0` | Move window to workspace 1–10 |
| `SUPER + S` | Toggle the `magic` scratchpad |
| `SUPER + SHIFT + S` | Move window to the scratchpad |
| `SUPER + scroll` | Walk through workspaces |

### `manage` submap — `SUPER + A`

Single letters, no modifier, while the submap is active. waybar shows the name
of the active submap. Exits: `escape`, `q`, `Return`.

| Keys | Action |
|---|---|
| `h/j/k/l` or arrows | Resize the window (repeats while held) |
| `SHIFT + h/j/k/l` | Move the window through the tree |
| `f` | Toggle floating |

### Pickers and system

| Keys | Action |
|---|---|
| `SUPER + SHIFT + Return` | Window switcher (walker `windows`) |
| `SUPER + SHIFT + V` | Clipboard history (cliphist) |
| `SUPER + SHIFT + E` | Symbols and emoji (walker `symbols`) |
| `SUPER + SHIFT + B` | Bluetooth devices (walker `bluetooth`) |
| `SUPER + SHIFT + C` | Screen colour picker (copies hex) |
| `SUPER + SHIFT + W` | Wallpaper picker |
| `SUPER + SPACE` | Cycle keyboard layout (us ↔ latam) |
| `SUPER + B` | Show/hide waybar (`waybar-toggle`) |
| `SUPER + N` | Night mode toggle |
| `SUPER + SHIFT + L` | Lock the session |
| `SUPER + X` / `SUPER + SHIFT + Q` | Power menu |

### Theme

| Keys | Action |
|---|---|
| `SUPER + SHIFT + T` | Pick a palette |
| `SUPER + ALT + T` | Pick a shape |
| `SUPER + ALT + C` | Pick a cursor |
| `SUPER + CTRL + T` | Next palette |
| `SUPER + CTRL + SHIFT + T` | Previous palette |
| `SUPER + SHIFT + A` | Rebuild the palette from the wallpaper |

### Notifications (dunst)

| Keys | Action |
|---|---|
| `SUPER + SHIFT + N` | Pop the last notification back up |
| `SUPER + CTRL + N` | Close all notifications |
| `SUPER + ALT + N` | Do not disturb (toggle) |

### Screenshots

| Keys | Action |
|---|---|
| `Print` | Flameshot GUI (annotate) |
| `SHIFT + Print` | Full screen → `~/Pictures/Screenshots` |
| `SUPER + Print` | Region → clipboard (grim/slurp) |
| `SUPER + SHIFT + Print` | Window → clipboard |
| `CTRL + Print` | Whole screen → clipboard |

### Laptop keys

Volume, mic mute and brightness run through `wpctl` / `brightnessctl`; media
keys through `playerctl`. All bound with `locked = true`, so they keep working
on the lock screen.

---

## 2. Ghostty — `~/.config/ghostty/config`

`alt` for splits, `ctrl+shift` for resizing. Every new surface starts herdr.

| Keys | Action |
|---|---|
| `alt + v` | Split right |
| `alt + d` | Split down |
| `alt + h/j/k/l` | Move between splits |
| `ctrl+shift + h/j/k/l` | Resize the split |
| `ctrl+alt + k` | Clear screen |
| `alt + s` | Dump the screen to a file and paste the path |
| `shift + enter` | Send a literal newline |

---

## 3. herdr — `~/.config/herdr/config.toml`

Prefix: `ctrl+a`.

| Keys | Action |
|---|---|
| `prefix + shift + 1..9` | Switch workspace |
| `prefix + alt + 1..9` | Focus agent |
| `prefix + shift + h/l` | Previous / next workspace |
| `prefix + tab` | Last pane |
| `prefix + n` or `ctrl+alt+]` | Next tab |
| `prefix + shift + o` | Open worktree |
| `prefix + alt + d` | Remove worktree |
| `prefix + alt + g` | lazygit in a pane |
| `prefix + alt + w` | Claude Code (work account) |

---

## 4. Zellij — `~/.config/zellij/config.kdl`

Starts in **locked** mode: no zellij binding fires until you unlock, which is
what keeps the terminal out of Neovim's way.

| Keys | Action |
|---|---|
| `ctrl + g` | Lock / unlock |
| `ctrl + p` | Pane mode |
| `ctrl + t` | Tab mode |
| `ctrl + n` | Resize mode |
| `ctrl + h` | Move mode |
| `ctrl + s` | Scroll mode |
| `ctrl + o` | Session mode |
| `ctrl + b` | tmux-compat mode |
| `ctrl + q` | Quit |

Inside pane mode: `h/j/k/l` focus, `n` new, `d` down, `r` right, `s` stacked,
`f` fullscreen, `w` floating, `x` close.

---

## 5. Neovim — `~/.config/nvim/lua/config/keymaps.lua`

LazyVim defaults plus:

| Keys | Action |
|---|---|
| `ctrl + h/j/k/l` | Navigate splits (and tmux panes) |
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

`ctrl + h/j/k/l` walks **tmux** panes at the edges, not zellij or herdr.

---

## 6. Walker — `~/.config/walker/config.toml`

Open with `SUPER + R`, then type a prefix:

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

Language module → toggle layout · bluetooth → blueman · network → nmtui ·
notifications → dunst history (right-click clears) · volume → audio output
picker · mic → mute · updates → paru · arch icon → walker · power → power menu.

---

## 8. Fish

`fish_vi_key_bindings` over the emacs defaults, starting in insert mode: the
emacs bindings stay available where vi mode leaves a gap.
