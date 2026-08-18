import os

# Definimos los esquemas de color
themes = {
    "doom_one": ["#282c34", "#1c1f24", "#dfdfdf", "#ff6655", "#bbc2cf", "#51afef", "#98be65", "#46d9ff", "#51afef", "#5699af"],
    "monokai_pro": ["#2d2a2e", "#221f22", "#fcfcfa", "#ff6188", "#72696a", "#fc9867", "#a9dc76", "#78dce8", "#ab9df2", "#ffd866"],
    "monokai": ["#272822", "#1e1f1c", "#f8f8f2", "#f92672", "#75715e", "#66d9ef", "#a6e22e", "#a1efe4", "#ae81ff", "#f4bf75"],
    "onedark": ["#282c34", "#1e222a", "#abb2bf", "#e06c75", "#5c6370", "#61afef", "#98c379", "#56b6c2", "#c678dd", "#d19a66"],
    "catpucchin": ["#1e1e2e", "#181825", "#cdd6f4", "#f38ba8", "#585b70", "#89b4fa", "#a6e3a1", "#94e2d5", "#f5c2e7", "#f9e2af"],
    "github_dark": ["#0d1117", "#161b22", "#c9d1d9", "#ff7b72", "#484f58", "#58a6ff", "#7ee787", "#39c5cf", "#bc8cff", "#d29922"],
    "material_ocean_darker": ["#0f111a", "#090b10", "#8f93a2", "#ff5370", "#546e7a", "#82b1ff", "#c3e88d", "#89ddff", "#c792ea", "#ffcb6b"],
    "dracula": ["#282a36", "#1e1f29", "#f8f8f2", "#ff5555", "#6272a4", "#8be9fd", "#50fa7b", "#8be9fd", "#bd93f9", "#ff79c6"],
    "gruvbox": ["#282828", "#1d2021", "#ebdbb2", "#cc241d", "#928374", "#458588", "#98971a", "#689d6a", "#b16286", "#d79921"],
    "nord": ["#2e3440", "#3b4252", "#d8dee9", "#bf616a", "#4c566a", "#81a1c1", "#a3be8c", "#88c0d0", "#b48ead", "#ebcb8b"],
    "tokyo_night": ["#24283b", "#1f2335", "#c0caf5", "#f7768e", "#414868", "#7aa2f7", "#9ece6a", "#7dcfff", "#bb9af7", "#e0af68"],
    "everforest": ["#2b3339", "#323c41", "#d3c6aa", "#e67e80", "#5c6a72", "#7fbbb3", "#a7c080", "#83c092", "#d699b6", "#dbbc7f"],
    "rose_pine": ["#191724", "#1f1d2e", "#e0def4", "#eb6f92", "#6e6a86", "#9ccfd8", "#31748f", "#ebbcba", "#c4a7e7", "#f6c177"],
    "kanagawa": ["#1f1f28", "#2a2a37", "#dcd7ba", "#c34043", "#727169", "#7e9cd8", "#76946a", "#6a9589", "#957fb8", "#c0a36e"],
    "nightfly": ["#011627", "#0b253a", "#acb4c2", "#fc514e", "#7c8f8f", "#82aaff", "#a1cd5e", "#7fdbca", "#c792ea", "#e3d18a"],
    "aura": ["#15141b", "#201e2a", "#edecee", "#ff6767", "#4d4d4d", "#a277ff", "#61ffca", "#61ffca", "#a277ff", "#ffca85"],
    "oxocarbon": ["#161616", "#262626", "#dde1e6", "#ff7eb6", "#393939", "#78a9ff", "#42be65", "#33b1ff", "#be95ff", "#ffe600"],
    "palenight": ["#292d3e", "#32374d", "#bfc7d5", "#f07178", "#434758", "#82b1ff", "#c3e88d", "#89ddff", "#c792ea", "#ffcb6b"],
    "sonokai": ["#181a1f", "#22252c", "#e2e2e3", "#ff657a", "#4f5666", "#71baf2", "#9ed072", "#6bc4b6", "#b888e2", "#e2be7f"],
    "ayu_dark": ["#0f1419", "#1a1f29", "#b3b1ad", "#ea6c73", "#5c6773", "#53bdfa", "#91b362", "#90e1c6", "#c594c5", "#f9af4f"]
}

# Archivo de estado que guardará el nombre del tema actual
theme_file = os.path.expanduser("~/.config/qtile/current_theme.txt")

try:
    with open(theme_file, "r") as f:
        active_theme = f.read().strip()
except FileNotFoundError:
    active_theme = "everforest" # Fallback por defecto

# Asignamos el esquema activo. 
# Mantenemos el nombre de la variable 'DoomOne' para no romper la compatibilidad 
# con tus otros módulos que ya la importan (layouts.py y screens.py).
colors = themes.get(active_theme, themes["everforest"])
