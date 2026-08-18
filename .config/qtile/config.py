# =========================================================
# Qtile Config Orchestrator
# =========================================================

# Importación de los módulos atómicos
from core.settings import IS_WAYLAND, IS_X11
from core.keys import keys
from core.groups import groups
from core.layouts import layouts, floating_layout
from core.screens import screens, widget_defaults, extension_defaults
from core.mouse import mouse
import core.hooks

# Opciones Core del Gestor de Ventanas
dgroups_key_binder = None
dgroups_app_rules = []  
follow_mouse_focus = True
bring_front_click = False
cursor_warp = True
auto_fullscreen = True
focus_on_window_activation = "smart"
reconfigure_screens = True
auto_minimize = True
wl_input_rules = None

# Java UI toolkits whitelist workaround
wmname = "LG3D"
