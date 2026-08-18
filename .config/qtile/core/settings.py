from libqtile import qtile

# Entorno
IS_WAYLAND = qtile.core.name == "wayland"
IS_X11 = qtile.core.name == "x11"

# Preferencias Base
mod = "mod4"                           # Tecla SUPER
myTerm = "ghostty"                     # Terminal por defecto
myBrowser = "brave-browser"            # Navegador web
