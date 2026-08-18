#!/usr/bin/env bash

# Crear el directorio si no existe
TARGET_DIR="$HOME/.config/alacritty/themes/themes"
mkdir -p "$TARGET_DIR"

# 1. NORD
cat <<'EOF' >"$TARGET_DIR/nord.toml"
[colors.primary]
background = "#2e3440"
foreground = "#d8dee9"

[colors.normal]
black   = "#3b4252"
red     = "#bf616a"
green   = "#a3be8c"
yellow  = "#ebcb8b"
blue    = "#81a1c1"
magenta = "#b48ead"
cyan    = "#88c0d0"
white   = "#e5e9f0"

[colors.bright]
black   = "#4c566a"
red     = "#bf616a"
green   = "#a3be8c"
yellow  = "#ebcb8b"
blue    = "#81a1c1"
magenta = "#b48ead"
cyan    = "#8fbcbb"
white   = "#eceff4"
EOF

# 2. TOKYO NIGHT
cat <<'EOF' >"$TARGET_DIR/tokyo_night.toml"
[colors.primary]
background = "#24283b"
foreground = "#c0caf5"

[colors.normal]
black   = "#1d202f"
red     = "#f7768e"
green   = "#9ece6a"
yellow  = "#e0af68"
blue    = "#7aa2f7"
magenta = "#bb9af7"
cyan    = "#7dcfff"
white   = "#a9b1d6"

[colors.bright]
black   = "#414868"
red     = "#f7768e"
green   = "#9ece6a"
yellow  = "#e0af68"
blue    = "#7aa2f7"
magenta = "#bb9af7"
cyan    = "#7dcfff"
white   = "#c0caf5"
EOF

# 3. EVERFOREST
cat <<'EOF' >"$TARGET_DIR/everforest.toml"
[colors.primary]
background = "#2b3339"
foreground = "#d3c6aa"

[colors.normal]
black   = "#4b565c"
red     = "#e67e80"
green   = "#a7c080"
yellow  = "#dbbc7f"
blue    = "#7fbbb3"
magenta = "#d699b6"
cyan    = "#83c092"
white   = "#d3c6aa"

[colors.bright]
black   = "#5c6a72"
red     = "#e67e80"
green   = "#a7c080"
yellow  = "#dbbc7f"
blue    = "#7fbbb3"
magenta = "#d699b6"
cyan    = "#83c092"
white   = "#e6e2cc"
EOF

# 4. ROSE PINE
cat <<'EOF' >"$TARGET_DIR/rose_pine.toml"
[colors.primary]
background = "#191724"
foreground = "#e0def4"

[colors.normal]
black   = "#26233a"
red     = "#eb6f92"
green   = "#31748f"
yellow  = "#f6c177"
blue    = "#9ccfd8"
magenta = "#c4a7e7"
cyan    = "#ebbcba"
white   = "#e0def4"

[colors.bright]
black   = "#6e6a86"
red     = "#eb6f92"
green   = "#31748f"
yellow  = "#f6c177"
blue    = "#9ccfd8"
magenta = "#c4a7e7"
cyan    = "#ebbcba"
white   = "#e0def4"
EOF

# 5. KANAGAWA
cat <<'EOF' >"$TARGET_DIR/kanagawa.toml"
[colors.primary]
background = "#1f1f28"
foreground = "#dcd7ba"

[colors.normal]
black   = "#090618"
red     = "#c34043"
green   = "#76946a"
yellow  = "#c0a36e"
blue    = "#7e9cd8"
magenta = "#957fb8"
cyan    = "#6a9589"
white   = "#c8c093"

[colors.bright]
black   = "#2a2a37"
red     = "#e46876"
green   = "#98bb6c"
yellow  = "#e6c384"
blue    = "#7fb4ca"
magenta = "#938aa9"
cyan    = "#7aa89f"
white   = "#dcd7ba"
EOF

# 6. NIGHTFLY
cat <<'EOF' >"$TARGET_DIR/nightfly.toml"
[colors.primary]
background = "#011627"
foreground = "#acb4c2"

[colors.normal]
black   = "#1d3b53"
red     = "#fc514e"
green   = "#a1cd5e"
yellow  = "#e3d18a"
blue    = "#82aaff"
magenta = "#c792ea"
cyan    = "#7fdbca"
white   = "#a1aab8"

[colors.bright]
black   = "#7c8f8f"
red     = "#ff5874"
green   = "#21c7a8"
yellow  = "#ecc740"
blue    = "#82aaff"
magenta = "#c792ea"
cyan    = "#7fdbca"
white   = "#d6deeb"
EOF

# 7. AURA
cat <<'EOF' >"$TARGET_DIR/aura.toml"
[colors.primary]
background = "#15141b"
foreground = "#edecee"

[colors.normal]
black   = "#110f18"
red     = "#ff6767"
green   = "#61ffca"
yellow  = "#ffca85"
blue    = "#a277ff"
magenta = "#a277ff"
cyan    = "#61ffca"
white   = "#edecee"

[colors.bright]
black   = "#4d4d4d"
red     = "#ff6767"
green   = "#61ffca"
yellow  = "#ffca85"
blue    = "#a277ff"
magenta = "#a277ff"
cyan    = "#61ffca"
white   = "#ffffff"
EOF

# 8. OXOCARBON
cat <<'EOF' >"$TARGET_DIR/oxocarbon.toml"
[colors.primary]
background = "#161616"
foreground = "#dde1e6"

[colors.normal]
black   = "#262626"
red     = "#ff7eb6"
green   = "#42be65"
yellow  = "#ffe600"
blue    = "#78a9ff"
magenta = "#be95ff"
cyan    = "#33b1ff"
white   = "#dde1e6"

[colors.bright]
black   = "#393939"
red     = "#ff7eb6"
green   = "#42be65"
yellow  = "#ffe600"
blue    = "#78a9ff"
magenta = "#be95ff"
cyan    = "#33b1ff"
white   = "#ffffff"
EOF

# 9. PALENIGHT
cat <<'EOF' >"$TARGET_DIR/palenight.toml"
[colors.primary]
background = "#292d3e"
foreground = "#bfc7d5"

[colors.normal]
black   = "#292d3e"
red     = "#f07178"
green   = "#c3e88d"
yellow  = "#ffcb6b"
blue    = "#82b1ff"
magenta = "#c792ea"
cyan    = "#89ddff"
white   = "#eeffff"

[colors.bright]
black   = "#434758"
red     = "#ff5370"
green   = "#c3e88d"
yellow  = "#ffcb6b"
blue    = "#82b1ff"
magenta = "#c792ea"
cyan    = "#89ddff"
white   = "#ffffff"
EOF

# 10. SONOKAI
cat <<'EOF' >"$TARGET_DIR/sonokai.toml"
[colors.primary]
background = "#181a1f"
foreground = "#e2e2e3"

[colors.normal]
black   = "#282c34"
red     = "#ff657a"
green   = "#9ed072"
yellow  = "#e2be7f"
blue    = "#71baf2"
magenta = "#b888e2"
cyan    = "#6bc4b6"
white   = "#e2e2e3"

[colors.bright]
black   = "#4f5666"
red     = "#ff657a"
green   = "#9ed072"
yellow  = "#e2be7f"
blue    = "#71baf2"
magenta = "#b888e2"
cyan    = "#6bc4b6"
white   = "#ffffff"
EOF
