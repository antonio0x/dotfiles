import os
import subprocess
from libqtile import hook
from core.settings import IS_WAYLAND

@hook.subscribe.startup_once
def start_once():
    home = os.path.expanduser("~")
    if IS_WAYLAND:
        subprocess.call([home + "/.config/qtile/autostart-wayland"])
    else:
        subprocess.call([home + "/.config/qtile/autostart-x11"])
