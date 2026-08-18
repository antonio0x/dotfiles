#!/usr/bin/env bash

# Crear el directorio si no existe
TARGET_DIR="$HOME/.config/alacritty/themes/themes"
mkdir -p "$TARGET_DIR"

# 1. DOOM ONE
cat <<'EOF' >"$TARGET_DIR/doom_one.toml"
[colors.primary]
background = "#282c34"
foreground = "#bbc2cf"

[colors.normal]
black   = "#1c1f24"
red     = "#ff6c6b"
green   = "#98be65"
yellow  = "#da8548"
blue    = "#51afef"
magenta = "#c678dd"
cyan    = "#46d9ff"
white   = "#abb2bf"

[colors.bright]
black   = "#5b6268"
red     = "#da8548"
green   = "#4db5bd"
yellow  = "#ecbe7b"
blue    = "#3071db"
magenta = "#a9a1e1"
cyan    = "#46d9ff"
white   = "#dfdfdf"
EOF

# 2. MONOKAI PRO
cat <<'EOF' >"$TARGET_DIR/monokai_pro.toml"
[colors.primary]
background = "#2d2a2e"
foreground = "#fcfcfa"

[colors.normal]
black   = "#2d2a2e"
red     = "#ff6188"
green   = "#a9dc76"
yellow  = "#ffd866"
blue    = "#fc9867"
magenta = "#ab9df2"
cyan    = "#78dce8"
white   = "#fcfcfa"

[colors.bright]
black   = "#72696a"
red     = "#ff6188"
green   = "#a9dc76"
yellow  = "#ffd866"
blue    = "#fc9867"
magenta = "#ab9df2"
cyan    = "#78dce8"
white   = "#fcfcfa"
EOF

# 3. MONOKAI CLASSIC
cat <<'EOF' >"$TARGET_DIR/monokai.toml"
[colors.primary]
background = "#272822"
foreground = "#f8f8f2"

[colors.normal]
black   = "#272822"
red     = "#f92672"
green   = "#a6e22e"
yellow  = "#f4bf75"
blue    = "#66d9ef"
magenta = "#ae81ff"
cyan    = "#a1efe4"
white   = "#f8f8f2"

[colors.bright]
black   = "#75715e"
red     = "#f92672"
green   = "#a6e22e"
yellow  = "#f4bf75"
blue    = "#66d9ef"
magenta = "#ae81ff"
cyan    = "#a1efe4"
white   = "#f9f8f5"
EOF

# 4. ONE DARK
cat <<'EOF' >"$TARGET_DIR/onedark.toml"
[colors.primary]
background = "#282c34"
foreground = "#abb2bf"

[colors.normal]
black   = "#282c34"
red     = "#e06c75"
green   = "#98c379"
yellow  = "#d19a66"
blue    = "#61afef"
magenta = "#c678dd"
cyan    = "#56b6c2"
white   = "#abb2bf"

[colors.bright]
black   = "#5c6370"
red     = "#e06c75"
green   = "#98c379"
yellow  = "#d19a66"
blue    = "#61afef"
magenta = "#c678dd"
cyan    = "#56b6c2"
white   = "#ffffff"
EOF

# 5. CATPPUCCIN MOCHA
cat <<'EOF' >"$TARGET_DIR/catpucchin.toml"
[colors.primary]
background = "#1e1e2e"
foreground = "#cdd6f4"

[colors.normal]
black   = "#45475a"
red     = "#f38ba8"
green   = "#a6e3a1"
yellow  = "#f9e2af"
blue    = "#89b4fa"
magenta = "#f5c2e7"
cyan    = "#94e2d5"
white   = "#bac2de"

[colors.bright]
black   = "#585b70"
red     = "#f38ba8"
green   = "#a6e3a1"
yellow  = "#f9e2af"
blue    = "#89b4fa"
magenta = "#f5c2e7"
cyan    = "#94e2d5"
white   = "#a6adc8"
EOF

# 6. GITHUB DARK
cat <<'EOF' >"$TARGET_DIR/github_dark.toml"
[colors.primary]
background = "#0d1117"
foreground = "#c9d1d9"

[colors.normal]
black   = "#161b22"
red     = "#ff7b72"
green   = "#7ee787"
yellow  = "#d29922"
blue    = "#58a6ff"
magenta = "#bc8cff"
cyan    = "#39c5cf"
white   = "#c9d1d9"

[colors.bright]
black   = "#484f58"
red     = "#ffa657"
green   = "#56d364"
yellow  = "#e3b341"
blue    = "#79c0ff"
magenta = "#d2a8ff"
cyan    = "#56e47f"
white   = "#ffffff"
EOF

# 7. MATERIAL OCEAN DARKER
cat <<'EOF' >"$TARGET_DIR/material_ocean_darker.toml"
[colors.primary]
background = "#0f111a"
foreground = "#8f93a2"

[colors.normal]
black   = "#000000"
red     = "#ff5370"
green   = "#c3e88d"
yellow  = "#ffcb6b"
blue    = "#82b1ff"
magenta = "#c792ea"
cyan    = "#89ddff"
white   = "#ffffff"

[colors.bright]
black   = "#546e7a"
red     = "#ff5370"
green   = "#c3e88d"
yellow  = "#ffcb6b"
blue    = "#82b1ff"
magenta = "#c792ea"
cyan    = "#89ddff"
white   = "#ffffff"
EOF
