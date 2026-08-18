#!/usr/bin/env bash
set -euo pipefail

# Internal keys (qtile/dunst/conky) -> Ghostty built-in theme name
declare -A GHOSTTY_THEME=(
  [doom_one]="Doom One"
  [monokai_pro]="Monokai Pro"
  [monokai]="Monokai Classic"
  [onedark]="One Half Dark"
  [catpucchin]="Catppuccin Mocha"
  [github_dark]="GitHub Dark Default"
  [material_ocean_darker]="Material Ocean"
  [dracula]="Dracula"
  [gruvbox]="Gruvbox Dark"
  [nord]="Nord"
  [tokyo_night]="TokyoNight Storm"
  [everforest]="Everforest Dark Hard"
  [rose_pine]="Rose Pine"
  [kanagawa]="Kanagawa Wave"
  [nightfly]="Moonfly"
  [aura]="Aura"
  [oxocarbon]="Oxocarbon"
  [palenight]="Pale Night Hc"
  [sonokai]="Sonokai"
  [ayu_dark]="Ayu"
)

THEMES=$(printf '%s\n' "${!GHOSTTY_THEME[@]}" | sort)

CHOICE=$(echo "$THEMES" | rofi -dmenu -i -p "Esquema Global:")
[[ -z "${CHOICE:-}" ]] && exit 0

GHOSTTY_NAME="${GHOSTTY_THEME[$CHOICE]:-}"
if [[ -z "$GHOSTTY_NAME" ]]; then
  notify-send "Theme switcher" "Tema desconocido: $CHOICE" 2>/dev/null || true
  exit 1
fi

# --- Qtile state ---
echo "$CHOICE" >"$HOME/.config/qtile/current_theme.txt"
sed -i "s/^COLORSCHEME=.*/COLORSCHEME=$CHOICE/" "$HOME/.config/qtile/autostart-x11"
[[ -f "$HOME/.config/qtile/autostart-wayland" ]] &&
  sed -i "s/^COLORSCHEME=.*/COLORSCHEME=$CHOICE/" "$HOME/.config/qtile/autostart-wayland"

# --- Ghostty ---
GHOSTTY_CONF="$HOME/.config/ghostty/config"
if [[ -f "$GHOSTTY_CONF" ]]; then
  if rg -q '^theme\s*=' "$GHOSTTY_CONF"; then
    sed -i "s|^theme\s*=.*|theme = ${GHOSTTY_NAME}|" "$GHOSTTY_CONF"
  else
    printf '\ntheme = %s\n' "$GHOSTTY_NAME" >>"$GHOSTTY_CONF"
  fi
  # Ghostty does not watch the file; force live reload via GTK action
  gdbus call --session \
    --dest com.mitchellh.ghostty \
    --object-path /com/mitchellh/ghostty \
    --method org.gtk.Actions.Activate \
    reload-config "[]" "{}" >/dev/null 2>&1 || true
fi

# --- Aesthetic services ---
pkill dunst 2>/dev/null || true
pkill conky 2>/dev/null || true
dunst -conf "$HOME/.config/dunst/$CHOICE" &
conky -c "$HOME/.config/conky/qtile/01/$CHOICE.conf" &

qtile cmd-obj -o cmd -f reload_config
