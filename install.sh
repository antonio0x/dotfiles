#!/usr/bin/env bash

set -euo pipefail

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log()  { echo -e "${GREEN}[+]${NC} $*"; }
warn() { echo -e "${YELLOW}[!]${NC} $*"; }
err()  { echo -e "${RED}[-]${NC} $*"; }
info() { echo -e "${BLUE}[i]${NC} $*"; }
dry()  { echo -e "${YELLOW}[DRY-RUN]${NC} $*"; }

detect_os() {
  if [[ -f /etc/os-release ]]; then
    . /etc/os-release
    OS_ID="${ID}"
    OS_VERSION="${VERSION_ID:-}"
  else
    err "Cannot detect OS. /etc/os-release not found."
    exit 1
  fi
}

detect_os
info "Detected OS: $OS_ID ${OS_VERSION:-}"

PKGMGR=""
case "$OS_ID" in
  debian|ubuntu|linuxmint|pop)
    PKGMGR="apt"
    ;;
  arch|manjaro|endeavouros)
    PKGMGR="pacman"
    ;;
  *)
    warn "Unsupported distro '$OS_ID'. Package installation will be skipped."
    ;;
esac

install_packages() {
  local -n pkgs=$1
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "Would install: ${pkgs[*]}"
    return
  fi
  if [[ -z "$PKGMGR" ]]; then
    warn "No package manager available."
    return
  fi
  case "$PKGMGR" in
    apt)
      sudo apt update && sudo apt install -y "${pkgs[@]}"
      ;;
    pacman)
      sudo pacman -Syu --noconfirm "${pkgs[@]}"
      ;;
  esac
}

ask() {
  local prompt="$1"
  local default="${2:-y}"
  if [[ $DRY_RUN -eq 1 ]]; then
    echo -e "${YELLOW}[DRY-RUN]${NC} $prompt (default: $default) -> assuming yes"
    return 0
  fi
  local yn
  read -rp "$(echo -e "${BLUE}?${NC} $prompt [Y/n]: ")" yn
  yn="${yn:-$default}"
  [[ "$yn" =~ ^[Yy] ]]
}

backup_and_link() {
  local src="$1"
  local dst="$2"
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "Would link $dst -> $src"
    [[ -e "$dst" ]] && dry "Would backup existing $dst -> ${dst}.bak"
    return
  fi
  local dst_dir
  dst_dir="$(dirname "$dst")"
  mkdir -p "$dst_dir"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "${dst}.bak"
    log "Backed up $dst -> ${dst}.bak"
  elif [[ -L "$dst" ]]; then
    rm "$dst"
  fi
  ln -sf "$src" "$dst"
  log "Linked $dst -> $src"
}

echo ""
echo "========================================="
echo "  Antonio's Dotfiles Installer"
echo "========================================="
echo ""

# --- Shell ---
if ask "Install shell configs? (zsh, bash, starship, p10k, atuin, carapace)"; then
  SHELL_PKGS=(zsh starship atuin)
  if [[ "$PKGMGR" == "apt" ]]; then
    SHELL_PKGS+=(fzf zoxide)
  fi
  install_packages SHELL_PKGS

  for f in .bashrc .zshrc .p10k.zsh .profile .gitconfig .gtkrc-2.0; do
    [[ -f "$SCRIPT_DIR/$f" ]] && backup_and_link "$SCRIPT_DIR/$f" "$HOME/$f"
  done
  [[ -f "$SCRIPT_DIR/.config/starship.toml" ]] && backup_and_link "$SCRIPT_DIR/.config/starship.toml" "$HOME/.config/starship.toml"
fi

# --- Editor ---
if ask "Install Neovim (LazyVim) config?"; then
  NVIM_PKGS=(neovim ripgrep fd-find unzip curl)
  install_packages NVIM_PKGS
  [[ -d "$SCRIPT_DIR/.config/nvim" ]] && backup_and_link "$SCRIPT_DIR/.config/nvim" "$HOME/.config/nvim"
  info "After install, open nvim and run :Lazy sync"
fi

# --- Window Manager ---
if ask "Install window manager configs? (qtile, rofi, dunst, nitrogen, conky)"; then
  WM_PKGS=()
  if [[ "$PKGMGR" == "apt" ]]; then
    WM_PKGS+=(qtile rofi dunst nitrogen conky-all picom feh)
  fi
  install_packages WM_PKGS

  for dir in qtile rofi dunst nitrogen conky touchegg autostart; do
    [[ -d "$SCRIPT_DIR/.config/$dir" ]] && backup_and_link "$SCRIPT_DIR/.config/$dir" "$HOME/.config/$dir"
  done
fi

# --- Terminal emulators ---
if ask "Install terminal emulator configs? (alacritty, kitty)"; then
  TERM_PKGS=()
  if [[ "$PKGMGR" == "apt" ]]; then
    TERM_PKGS+=(alacritty kitty)
  fi
  install_packages TERM_PKGS

  for dir in alacritty kitty; do
    [[ -d "$SCRIPT_DIR/.config/$dir" ]] && backup_and_link "$SCRIPT_DIR/.config/$dir" "$HOME/.config/$dir"
  done
fi

# --- Music ---
if ask "Install music player configs? (mpd, ncmpcpp, cava)"; then
  MUSIC_PKGS=()
  if [[ "$PKGMGR" == "apt" ]]; then
    MUSIC_PKGS+=(mpd ncmpcpp cava)
  fi
  install_packages MUSIC_PKGS

  for dir in mpd ncmpcpp cava; do
    [[ -d "$SCRIPT_DIR/.config/$dir" ]] && backup_and_link "$SCRIPT_DIR/.config/$dir" "$HOME/.config/$dir"
  done
fi

# --- Tools ---
if ask "Install tool configs? (ranger, btop, htop, lazygit, lazydocker, flameshot, fish)"; then
  TOOL_PKGS=()
  if [[ "$PKGMGR" == "apt" ]]; then
    TOOL_PKGS+=(ranger btop htop flameshot fish)
  fi
  install_packages TOOL_PKGS

  for dir in ranger btop htop lazygit lazydocker flameshot fish carapace; do
    [[ -d "$SCRIPT_DIR/.config/$dir" ]] && backup_and_link "$SCRIPT_DIR/.config/$dir" "$HOME/.config/$dir"
  done
fi

# --- Misc config files ---
for f in pavucontrol.ini mimeapps.list; do
  [[ -f "$SCRIPT_DIR/.config/$f" ]] && backup_and_link "$SCRIPT_DIR/.config/$f" "$HOME/.config/$f"
done

# --- Pre-commit hook ---
if ask "Install pre-commit hook for secret scanning?"; then
  if [[ $DRY_RUN -eq 1 ]]; then
    dry "Would run setup-hooks.sh"
  else
    bash "$SCRIPT_DIR/setup-hooks.sh"
  fi
fi

echo ""
log "Done! Restart your shell or run 'source ~/.zshrc' to apply changes."
