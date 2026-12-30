# Dotfiles — Antonio's Personal Configuration

Daily-driver configs for Arch Linux on Wayland: Hyprland (themed by [HyDE](https://github.com/HyDE-Project/HyDE)) and SwayFX as a lighter session, with Fish, Ghostty, Zellij, Neovim/LazyVim and MPD.

## Set up a new machine

You need Arch Linux (or a derivative), `git`, and `sudo` access.

1. **Install HyDE first** if you want the Hyprland session. It replaces files in `~/.config`, so it has to run before these configs. It also provides the GTK, icon and cursor themes that both sessions use.

   ```bash
   sudo pacman -S --needed git base-devel
   git clone --depth 1 https://github.com/HyDE-Project/HyDE ~/HyDE
   cd ~/HyDE/Scripts && ./install.sh
   ```

2. **Install these configs.**

   ```bash
   git clone https://github.com/antonio0x/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ./install.sh --dry-run   # preview, changes nothing
   ./install.sh             # asks before each step
   ```

3. Log out, log back in, and go through [After installing](#after-installing).

| Command | Description |
|---------|-------------|
| `make install` / `./install.sh` | Ask before each step |
| `./install.sh --yes` | Accept every step |
| `make dry-run` / `./install.sh --dry-run` | Print what would happen |
| `make hooks` / `./setup-hooks.sh` | Install the secret-scanning commit hook |

### What the installer does

- Installs [`packages/pacman.txt`](packages/pacman.txt), and [`packages/aur.txt`](packages/aur.txt) when `paru` or `yay` is available.
- Links each tracked file into `$HOME`. Edit the file in either place and it shows up in `git status`.
- **Copies** instead of linking the files that tools rewrite (theme colors, GUI settings) and the ones that contain an absolute home path, which it adjusts to your user. To save changes to those, copy them back into the repository.
- Moves anything it replaces to `~/.dotfiles-backup/`.
- Enables the battery alert when there is a `BAT0`, and the Obsidian sync when the vault exists.

It is safe to run again after a `git pull`. Copied files that differ are backed up and replaced, so a theme chosen on that machine goes back to the one in the repository.

## After installing

| What | How |
|------|-----|
| Default shell | `chsh -s /usr/bin/fish` |
| Fish plugins | `fisher update` |
| GitHub login | `gh auth login` |
| Commit signing | `.gitconfig` signs every commit. Import the GPG key or create one and set `user.signingkey`; until then, commits fail |
| SSH key | Fish loads `~/.ssh/id_ed25519` through keychain. Create or copy it |
| Neovim | Open `nvim` and wait for the plugins to install |
| Monitors | Outputs are set to `eDP-1` and `HDMI-A-1` in `.config/hypr/hyprland.lua` and `.config/sway/config`. List yours with `hyprctl monitors` or `swaymsg -t get_outputs` |
| Obsidian | Clone the vault to `~/Obsidian Vault`, then run `./install.sh` again to enable the sync timer |

These are used by the configs but are not packaged, so install them from their own sources: `herdr` (Ghostty starts it, and falls back to Bash without it), `engram`, `gentle-ai`, `codegraph`, and `whisper` (used by `transcribir`).

## Configurations

| Area | Path | Notes |
|------|------|-------|
| Hyprland | `.config/hypr/` | Loads HyDE, then overrides it. [Keybindings](.config/hypr/KEYBINDINGS.md) |
| Sway | `.config/sway/` | SwayFX session. [Keybindings](.config/sway/KEYBINDINGS.md) |
| Waybar | `.config/waybar/` | `config.jsonc` for Hyprland, `sway/` for Sway |
| Launcher, notifications | `.config/rofi/`, `.config/dunst/`, `.config/walker/` | |
| Lock and idle | `.config/hypr/hyprlock.conf`, `.config/hypr/hypridle.conf`, `.config/swaylock/` | |
| Terminal | `.config/ghostty/`, `.config/zellij/` | |
| Shell | `.config/fish/`, `.config/starship/`, `.config/atuin/`, `.config/carapace/` | |
| Editor | `.config/nvim/` | LazyVim |
| Git | `.gitconfig`, `.config/git/`, `.config/lazygit/` | Diffs through delta |
| Music | `.config/mpd/`, `.config/ncmpcpp/`, `.config/cava/`, `.config/yt-dlp/` | Run `music` |
| AI tools | `.config/opencode/`, `.config/gga/`, `.config/herdr/` | |
| User services | `.config/systemd/user/` | Battery alert, Obsidian sync, Waybar memory cap |
| Scripts | `.local/bin/` | Each one documents itself in its header |

Some older files are kept for reference only and are not installed; `is_skipped` in `install.sh` lists them.

## Customization

| What | How |
|------|-----|
| Hyprland theme | HyDE's own menus |
| Sway theme and wallpaper | `sway-theme`, or `Super+Shift+T` |
| Wallpapers | Add images to `.config/hypr/wallpapers/` |
| Neovim plugins | `.config/nvim/lua/plugins/` |
| MPD music folder | `music_directory` in `.config/mpd/mpd.conf` |

## Security

This repository is public. A **pre-commit hook** scans staged files for private keys, API tokens and passwords. Activate it with `make hooks`.

`.gitignore` also blocks `*.key`, `*.pem`, `.env*`, `*secrets*` and `*credentials*`, plus these files, which hold passwords or machine state:

| Not in this repository | Reason |
|------------------------|--------|
| `~/.ssh/`, `~/.gnupg/`, `~/.aws/`, `~/.docker/` | Keys and credentials |
| `.config/gh/`, `.config/github-copilot/` | Auth tokens |
| `.config/opencode/service.json` | Service password |
| `.config/obs-studio/plugin_config/obs-websocket/` | Remote control password |
| `.config/fish/fish_variables` | Agent sockets and cloud profile names |
| `~/.claude/` | Session history and credentials |
| Browser profiles | Personal data |

## License

MIT — see [LICENSE](LICENSE).
