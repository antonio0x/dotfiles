#!/usr/bin/env bash
# install.sh — set up these dotfiles on an Arch Linux machine.
#
#   ./install.sh             Ask before each step.
#   ./install.sh --yes       Accept every step.
#   ./install.sh --dry-run   Print what would happen; change nothing.
#
# Every tracked file is handled on its own, never as a whole directory, so
# files an application creates later stay out of the repository. Most files are
# symlinked. Files that tools rewrite, or that contain an absolute home path,
# are copied instead. Anything replaced is moved to ~/.dotfiles-backup/.

set -euo pipefail

DRY_RUN=0
ASSUME_YES=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --yes|-y)  ASSUME_YES=1 ;;
    --help|-h) sed -n '2,12s/^# \{0,1\}//p' "$0"; exit 0 ;;
    *) printf 'Unknown option: %s (see --help)\n' "$arg" >&2; exit 64 ;;
  esac
done

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)-$$"
# Home directory these configs were written in; rewritten when copying.
SOURCE_HOME="/home/antonio"
# $HOME with the characters that are special in a sed replacement escaped.
HOME_ESCAPED="$(printf '%s' "$HOME" | sed 's/[\\&|]/\\&/g')"

log()  { echo -e "${GREEN}[+]${NC} $*"; }
warn() { echo -e "${YELLOW}[!]${NC} $*"; }
err()  { echo -e "${RED}[-]${NC} $*" >&2; }
info() { echo -e "${BLUE}[i]${NC} $*"; }
dry()  { echo -e "${YELLOW}[DRY-RUN]${NC} $*"; }

ask() {
  if [[ $DRY_RUN -eq 1 || $ASSUME_YES -eq 1 ]]; then
    info "$1 -> yes"
    return 0
  fi
  local yn
  read -rp "$(echo -e "${BLUE}?${NC} $1 [Y/n]: ")" yn || return 1
  [[ "${yn:-y}" =~ ^[Yy] ]]
}

read_list() { sed -e 's/#.*//' -e 's/[[:space:]]//g' -e '/^$/d' "$1"; }

# Repository files that are not installed into $HOME.
is_skipped() {
  case "$1" in
    # Repository plumbing and documentation
    README.md|LICENSE|Makefile|install.sh|setup-hooks.sh|pre-commit.example) return 0 ;;
    .gitignore|.gitattributes|packages/*|.config/*/KEYBINDINGS.md) return 0 ;;
    # systemd enablement links; packages and enable_services create them
    .config/systemd/user/*.wants/*) return 0 ;;
    # Kept for reference: replaced by HyDE/sway-theme or specific to the old Debian setup
    .profile|.config/.atl/*|.config/theming/*|.config/gtk-2.0/*|.config/hypr/hyprpaper.conf) return 0 ;;
    .local/bin/power-menu|.local/bin/screenshot|.local/bin/theme|.local/bin/wallpaper-picker) return 0 ;;
    .config/fish/functions/fish_prompt.fish|.config/fish/functions/fish_right_prompt.fish) return 0 ;;
    .config/opencode/command/*|.config/opencode/plugins/review-result-artifacts.ts) return 0 ;;
    .config/opencode/skills/impeccable/*|.config/opencode/skills/marketingskills/*) return 0 ;;
    ".config/obs-studio/basic/profiles/Sin Título/"*|".config/obs-studio/basic/scenes/Sin Título"*) return 0 ;;
    # Downloaded or created by the application itself
    .config/obs-studio/plugin_config/*|.config/mpd/sticker.sql) return 0 ;;
  esac
  return 1
}

# Files that tools rewrite in place (sway-theme, HyDE, GUI settings). Linking
# them would turn every theme switch into a change in the repository.
is_copied() {
  case "$1" in
    .config/sway/theme.conf|.config/sway/palettes/auto.conf|.config/ghostty/config) return 0 ;;
    .config/waybar/config.jsonc|.config/waybar/sway/colors.css|.config/rofi/colors.rasi) return 0 ;;
    .config/dunst/dunstrc.d/*|.config/cava/config|.config/btop/*|.config/htop/*) return 0 ;;
    .config/gtk-3.0/settings.ini|.gtkrc-2.0|.config/mimeapps.list|.config/pavucontrol.ini) return 0 ;;
    .config/obs-studio/*|.config/vlc/*|.config/flameshot/*|.config/mpd/playlists/*) return 0 ;;
  esac
  grep -qIF "$SOURCE_HOME" "$SCRIPT_DIR/$1"
}

# Move aside whatever is at ~/<path>, keeping its relative path.
back_up() {
  BACKED_UP=$((BACKED_UP + 1))
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "back up ~/$1"
    return
  fi
  mkdir -p "$BACKUP_DIR/$(dirname "$1")"
  mv "$HOME/$1" "$BACKUP_DIR/$1"
}

# A file or a dangling link can sit where a parent directory is needed.
clear_parents() {
  local path="" part
  local -a parts
  IFS=/ read -ra parts <<< "$(dirname "$1")"
  for part in "${parts[@]}"; do
    path="${path:+$path/}$part"
    [[ -d "$HOME/$path" ]] && continue
    [[ ! -e "$HOME/$path" && ! -L "$HOME/$path" ]] || back_up "$path"
    # Nothing below this point can exist.
    return 0
  done
}

LINKED=0
COPIED=0
UNCHANGED=0
BACKED_UP=0

install_file() {
  local rel="$1" src="$SCRIPT_DIR/$1" dst="$HOME/$1" mode=link

  # Already ours, directly or through a linked parent directory. Touching it
  # would modify the repository itself.
  if [[ -e "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    UNCHANGED=$((UNCHANGED + 1))
    return
  fi

  if is_copied "$rel"; then
    mode=copy
    if [[ -f "$dst" ]] && sed "s|$SOURCE_HOME|$HOME_ESCAPED|g" "$src" | cmp -s - "$dst"; then
      UNCHANGED=$((UNCHANGED + 1))
      return
    fi
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    back_up "$rel"
  fi

  if [[ $mode == copy ]]; then COPIED=$((COPIED + 1)); else LINKED=$((LINKED + 1)); fi
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "$mode ~/$rel"
    return
  fi

  clear_parents "$rel"
  mkdir -p "$(dirname "$dst")"
  if [[ $mode == copy ]]; then
    # LC_ALL=C keeps sed byte-exact on files that are not valid UTF-8.
    LC_ALL=C sed "s|$SOURCE_HOME|$HOME_ESCAPED|g" "$src" > "$dst"
    [[ ! -x "$src" ]] || chmod +x "$dst"
  else
    ln -s "$src" "$dst"
  fi
}

install_configs() {
  local rel
  while IFS= read -r -d '' rel; do
    is_skipped "$rel" || install_file "$rel"
  done < <(git -C "$SCRIPT_DIR" ls-files -z)

  log "Configs: $LINKED linked, $COPIED copied, $UNCHANGED unchanged, $BACKED_UP backed up"
  [[ $BACKED_UP -eq 0 || $DRY_RUN -eq 1 ]] || info "Previous files are in $BACKUP_DIR"
}

install_pacman_packages() {
  local pkgs
  mapfile -t pkgs < <(read_list "$SCRIPT_DIR/packages/pacman.txt")
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "pacman -S --needed: ${#pkgs[@]} packages"
    return
  fi
  sudo pacman -Syu --needed "${pkgs[@]}"
}

install_aur_packages() {
  local pkgs helper=""
  mapfile -t pkgs < <(read_list "$SCRIPT_DIR/packages/aur.txt")
  if command -v paru >/dev/null; then helper=paru; elif command -v yay >/dev/null; then helper=yay; fi
  if [[ -z "$helper" ]]; then
    warn "No AUR helper (paru or yay). Install these by hand: ${pkgs[*]}"
  elif [[ $DRY_RUN -eq 1 ]]; then
    dry "$helper -S --needed: ${pkgs[*]}"
  else
    "$helper" -S --needed "${pkgs[@]}"
  fi
}

hyde_installed() { [[ -r "${XDG_DATA_HOME:-$HOME/.local/share}/hypr/hyde.lua" ]]; }

enable_services() {
  local units=()
  # Laptop only: the script reads BAT0.
  [[ -d /sys/class/power_supply/BAT0 ]] && units+=(battery-alert.timer)
  # Only useful once the vault has been cloned.
  [[ -d "$HOME/Obsidian Vault/.git" ]] && units+=(obsidian-sync.timer)

  if [[ $DRY_RUN -eq 1 ]]; then
    dry "systemctl --user daemon-reload; enable: ${units[*]:-none}"
    return
  fi
  if ! systemctl --user daemon-reload; then
    warn "No systemd user session. Enable by hand later: ${units[*]:-none}"
    return
  fi
  [[ ${#units[@]} -eq 0 ]] || systemctl --user enable --now "${units[@]}" \
    || warn "Could not enable: ${units[*]}"
}

if ! command -v git >/dev/null || ! git -C "$SCRIPT_DIR" rev-parse --git-dir >/dev/null 2>&1; then
  err "Run this from a git clone of the repository, with git installed."
  exit 1
fi

echo ""
echo "========================================="
echo "  Antonio's Dotfiles Installer"
echo "========================================="
echo ""

if command -v pacman >/dev/null; then
  if ask "Install packages from the official repositories?"; then install_pacman_packages; fi
  if ask "Install AUR packages?"; then install_aur_packages; fi
else
  warn "pacman not found: skipping packages. These configs target Arch Linux."
fi

if ! hyde_installed; then
  warn "HyDE is not installed. The Hyprland config needs it, and it also provides"
  warn "the GTK, icon and cursor themes. HyDE replaces files in ~/.config, so"
  warn "install it BEFORE these configs (see README). Sway works without it."
  if ! ask "Continue without HyDE?"; then exit 0; fi
fi

if ask "Install the configs into $HOME?"; then install_configs; fi
if ask "Enable the systemd user timers?"; then enable_services; fi

if ask "Install the pre-commit hook for secret scanning?"; then
  if [[ $DRY_RUN -eq 1 ]]; then dry "setup-hooks.sh"; else bash "$SCRIPT_DIR/setup-hooks.sh"; fi
fi

echo ""
log "Done. Log out and back in, then follow 'After installing' in the README."
