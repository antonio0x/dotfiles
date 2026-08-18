# Dotfiles — Antonio's Personal Configuration

My daily-driver configs for Debian 13 (trixie): a tiling WM workflow built around Qtile, Neovim/LazyVim, Zsh with Powerlevel10k, and MPD for music. Designed to be reproducible on a fresh install with a single interactive script.

## Quick Start

| Method | Command | Description |
|--------|---------|-------------|
| Interactive | `./install.sh` | Walks through each component, installs deps, creates symlinks |
| Preview | `./install.sh --dry-run` | Shows what would happen without changing anything |
| Manual | `ln -sf $(pwd)/.config/nvim ~/.config/nvim` | Link individual configs as needed |

```bash
git clone git@github.com:antonio0x/dotfiles.git ~/dotfiles-mios
cd ~/dotfiles-mios
make install   # or: ./install.sh
```

## Tools Overview & Philosophy

### Qtile (Window Manager)
- **Why**: Python-native tiling WM — hackable without learning a new language, X11-native
- **Key features**: Custom keybindings, multi-monitor layouts, widget bar with system stats, scratchpads
- **Usage**: `Super+Return` opens terminal, `Super+Space` launches Rofi, `Super+Shift+Q` quits

### Neovim + LazyVim (Editor)
- **Why**: LazyVim gives a full IDE out of the box; lazy.nvim keeps plugins lazy-loaded for fast startup
- **Key features**: LSP for Go/TS/Python, Telescope for fuzzy finding, custom spell files (EN + ES)
- **Usage**: `:Lazy sync` after first install, `<leader>ff` for file search, `<leader>sg` for grep

### Zsh + Oh My Zsh + Powerlevel10k (Shell)
- **Why**: Zsh for completions, OMZ for plugin ecosystem, P10k for the fastest and most informative prompt
- **Key features**: Instant prompt, git status in prompt, directory abbreviations, syntax highlighting
- **Usage**: `p10k configure` to re-run the wizard, `z` for zoxide jumps

### Starship (Cross-shell prompt)
- **Why**: Fallback prompt for non-Zsh shells (bash, fish); consistent look everywhere
- **Key features**: Git status, package versions, command duration, error codes
- **Usage**: Automatically active when `starship.toml` is in `~/.config/`

### MPD + ncmpcpp (Music)
- **Why**: Client-server model — MPD runs headless, ncmpcpp is the TUI; low resource usage
- **Key features**: Custom keybindings, visualizer via cava, playlist management
- **Usage**: `ncmpcpp` to launch TUI, `mpc play/pause/next` from any terminal

### Rofi (Launcher)
- **Why**: Lightweight, scriptable, and themeable application launcher and window switcher
- **Key features**: App launcher, window switcher, custom scripts (emoji picker, clipboard)
- **Usage**: `Super+Space` for apps, `Super+Tab` for window switcher

### Dunst (Notifications)
- **Why**: Minimal notification daemon that stays out of the way
- **Key features**: Custom urgency colors, notification history, icon support
- **Usage**: `Super+Shift+N` to view history, `dunstctl close-all` to clear

### Ranger (File Manager)
- **Why**: Vim-keybindings in a file manager; fast navigation without leaving the terminal
- **Key features**: Preview for images/PDFs, bulk rename, devicons
- **Usage**: `ranger` to launch, `yy` to copy, `pp` to paste, `S` to open shell at cwd

### Alacritty & Kitty (Terminals)
- **Why**: GPU-accelerated terminals; Alacritty for speed, Kitty for image protocol and ligatures
- **Key features**: Custom color scheme, font configuration, keybindings
- **Usage**: Both configured with the same color palette for consistency

### Cava (Audio Visualizer)
- **Why**: Eye candy that visualizes MPD output in the terminal
- **Key features**: Gradient colors, smooth animation, configurable bar width
- **Usage**: `cava` in a split terminal next to ncmpcpp

### btop / htop (System Monitors)
- **Why**: btop for beautiful dashboards, htop as a reliable fallback
- **Key features**: Custom themes, process filtering, network monitoring
- **Usage**: `btop` or `htop` in any terminal

### Flameshot (Screenshots)
- **Why**: Best screenshot tool on Linux — annotation, blur, arrows, upload
- **Key features**: Region capture, pin to screen, copy to clipboard
- **Usage**: `flameshot gui` or bind to `Print` key

### Conky (System Info)
- **Why**: Lightweight system monitor that renders directly on the desktop
- **Key features**: CPU/RAM/network stats, weather, custom Lua scripts
- **Usage**: `conky -c ~/.config/conky/conky.conf` or auto-started via Qtile

## Installation Guide (Detailed)

### Prerequisites

- [ ] Debian 13 (trixie) or Ubuntu 22.04+
- [ ] `git` installed
- [ ] `sudo` access for package installation
- [ ] X11 display server (not Wayland)

### Shell (Zsh + P10k + Starship)

```bash
# Install
sudo apt install zsh starship fzf zoxide

# Set as default shell
chsh -s $(which zsh)

# Apply config
ln -sf ~/dotfiles-mios/.zshrc ~/.zshrc
ln -sf ~/dotfiles-mios/.p10k.zsh ~/.p10k.zsh
ln -sf ~/dotfiles-mios/.config/starship.toml ~/.config/starship.toml

# Post-install: restart terminal, run p10k configure if prompt looks wrong
```

### Neovim (LazyVim)

```bash
sudo apt install neovim ripgrep fd-find unzip curl
ln -sf ~/dotfiles-mios/.config/nvim ~/.config/nvim
nvim  # LazyVim will auto-bootstrap lazy.nvim on first run
# Inside nvim: :Lazy sync
```

### Qtile

```bash
sudo apt install qtile picom feh
ln -sf ~/dotfiles-mios/.config/qtile ~/.config/qtile
# Log out and select Qtile from your display manager
```

### Music (MPD + ncmpcpp + Cava)

```bash
sudo apt install mpd ncmpcpp cava
ln -sf ~/dotfiles-mios/.config/mpd ~/.config/mpd
ln -sf ~/dotfiles-mios/.config/ncmpcpp ~/.config/ncmpcpp
ln -sf ~/dotfiles-mios/.config/cava ~/.config/cava
systemctl --user enable --now mpd
```

### Rofi + Dunst

```bash
sudo apt install rofi dunst
ln -sf ~/dotfiles-mios/.config/rofi ~/.config/rofi
ln -sf ~/dotfiles-mios/.config/dunst ~/.config/dunst
```

## Configurations

| Tool | Path | Description |
|------|------|-------------|
| Bash | `~/.bashrc` | Bash shell config |
| Zsh | `~/.zshrc` | Zsh shell config with OMZ |
| P10k | `~/.p10k.zsh` | Powerlevel10k theme config |
| Profile | `~/.profile` | Login shell profile |
| Git | `~/.gitconfig` | Git aliases and settings |
| GTK 2 | `~/.gtkrc-2.0` | GTK2 theme settings |
| Qtile | `~/.config/qtile/` | Window manager config |
| Neovim | `~/.config/nvim/` | LazyVim-based editor config |
| Alacritty | `~/.config/alacritty/` | GPU terminal config |
| Kitty | `~/.config/kitty/` | Terminal with image support |
| Rofi | `~/.config/rofi/` | App launcher config |
| Dunst | `~/.config/dunst/` | Notification daemon config |
| MPD | `~/.config/mpd/` | Music server config |
| ncmpcpp | `~/.config/ncmpcpp/` | Music TUI client config |
| Cava | `~/.config/cava/` | Audio visualizer config |
| Ranger | `~/.config/ranger/` | Vim-like file manager config |
| btop | `~/.config/btop/` | System monitor config |
| htop | `~/.config/htop/` | Process viewer config |
| Flameshot | `~/.config/flameshot/` | Screenshot tool config |
| Nitrogen | `~/.config/nitrogen/` | Wallpaper manager config |
| Conky | `~/.config/conky/` | Desktop system monitor |
| Starship | `~/.config/starship.toml` | Cross-shell prompt |
| Fish | `~/.config/fish/` | Fish shell config |
| Atuin | `~/.config/atuin/` | Shell history sync |
| Carapace | `~/.config/carapace/` | Shell completion engine |
| Lazygit | `~/.config/lazygit/` | Git TUI config |
| Lazydocker | `~/.config/lazydocker/` | Docker TUI config |
| Touchegg | `~/.config/touchegg/` | Touchpad gestures |
| Autostart | `~/.config/autostart/` | XDG autostart entries |

## Prerequisites

- [x] Debian 13 (trixie) or compatible
- [ ] `git`, `curl`, `unzip` installed
- [ ] X11 session (not Wayland)
- [ ] Nerd Font installed (for P10k icons and devicons)
- [ ] `sudo` access for apt packages

## Customization

| What | How |
|------|-----|
| Wallpaper | Edit `~/.config/nitrogen/bg-saved.cfg` or run `nitrogen` GUI |
| Rofi theme | Modify `~/.config/rofi/config.rasi` |
| Neovim plugins | Edit `~/.config/nvim/lua/plugins/` then `:Lazy sync` |
| Qtile keybindings | Edit `~/.config/qtile/config.py` |
| Terminal colors | Edit `~/.config/alacritty/alacritty.toml` or `~/.config/kitty/kitty.conf` |
| Dunst colors | Edit `~/.config/dunst/dunstrc` |
| MPD music dir | Edit `~/.config/mpd/mpd.conf` → `music_directory` |
| Git identity | Edit `~/.gitconfig` → `[user]` section |

## Security

This repo includes a **pre-commit hook** that scans staged files for secrets:

- Private keys (RSA, DSA, EC, OpenSSH)
- API tokens (AWS, GitHub, OpenAI, Anthropic)
- Passwords and secrets in config files
- Bearer tokens

### Activate the hook

```bash
make hooks
# or
./setup-hooks.sh
```

### Bypass (if needed)

```bash
git commit --no-verify -m "commit message"
```

### What's excluded

The `.gitignore` blocks `*.key`, `*.pem`, `.env*`, `*secrets*`, and `*credentials*` files from being tracked.

## Excluded Configs (not in this repo)

| Config | Reason |
|--------|--------|
| `BraveSoftware/` | Browser data, not config |
| `github-copilot/` | Contains auth tokens |
| `Nextcloud/` | Sync client credentials |
| `Docker Desktop/` | App data, not config |
| `TabNine/` | AI completion auth |
| `JetBrains/` | IDE licenses and cache |
| `obsidian/` | Vault data and plugins |
| `opencode/` | Contains API keys |
| `pulse/` | Audio runtime state |
| `~/.ssh/` | Private keys |
| `~/.aws/` | AWS credentials |
| `~/.gnupg/` | GPG keys |
| `~/.docker/` | Docker auth tokens |
| `~/.oh-my-zsh/` | Plugin repo (install via OMZ) |

## License

MIT — see [LICENSE](LICENSE).
