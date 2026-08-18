import os
from libqtile.config import Key, KeyChord
from libqtile.lazy import lazy
from libqtile import qtile
from core.settings import mod, myTerm, myBrowser
from core.groups import groups

# Funciones personalizadas
@lazy.layout.function
def add_treetab_section(layout):
    prompt = qtile.widgets_map["prompt"]
    prompt.start_input("Section name: ", layout.cmd_add_section)

@lazy.function
def minimize_all(qtile):
    for win in qtile.current_group.windows:
        if hasattr(win, "toggle_minimize"):
            win.toggle_minimize()
           
@lazy.function
def maximize_by_switching_layout(qtile):
    current_layout_name = qtile.current_group.layout.name
    if current_layout_name == 'monadtall':
        qtile.current_group.layout = 'max'
    elif current_layout_name == 'max':
        qtile.current_group.layout = 'monadtall'

keys = [
    # Multimedia & Hardware
    Key([], "XF86AudioLowerVolume", lazy.spawn("amixer -q sset Master 5%-")),
    Key([], "XF86AudioRaiseVolume", lazy.spawn("amixer -q sset Master 5%+")),
    Key([], "XF86AudioMute", lazy.spawn("amixer -q sset Master toggle")),
    Key([], "XF86MonBrightnessUp", lazy.spawn("brightnessctl set +10%")),
    Key([], "XF86MonBrightnessDown", lazy.spawn("brightnessctl set 10%-")),
    
    # Esenciales
    Key([mod], "Return", lazy.spawn(myTerm), desc="Terminal"),
    Key([mod, "shift"], "Return", lazy.spawn("rofi -show drun -show-icons"), desc='Run Launcher'),
    Key([mod], "w", lazy.spawn(myBrowser), desc='Web browser'),
    Key([mod], "b", lazy.hide_show_bar(position='all'), desc="Toggles bar"),
    Key([mod], "Tab", lazy.next_layout(), desc="Toggle layouts"),
    Key([mod, "shift"], "c", lazy.window.kill(), desc="Kill window"),
    Key([mod, "shift"], "r", lazy.reload_config(), desc="Reload config"),
    Key([mod, "shift"], "q", lazy.spawn("dm-logout -r"), desc="Logout menu"),
    Key([mod, "shift"], "s", lazy.spawn("flameshot gui"), desc="Takescreenshot"),
    Key([mod], "r", lazy.spawncmd(), desc="Spawn command prompt"),
    Key([mod, "shift"], "T", lazy.spawn("conky-toggle"), desc="Conky toggle"),
    
    # Navegación
    Key([mod], "h", lazy.layout.left(), desc="Move focus left"),
    Key([mod], "l", lazy.layout.right(), desc="Move focus right"),
    Key([mod], "j", lazy.layout.down(), desc="Move focus down"),
    Key([mod], "k", lazy.layout.up(), desc="Move focus up"),
    Key([mod], "space", lazy.layout.next(), desc="Move focus to other window"),

    # Movimiento de ventanas
    Key([mod, "shift"], "h", lazy.layout.shuffle_left(), lazy.layout.move_left().when(layout=["treetab"])),
    Key([mod, "shift"], "l", lazy.layout.shuffle_right(), lazy.layout.move_right().when(layout=["treetab"])),
    Key([mod, "shift"], "j", lazy.layout.shuffle_down(), lazy.layout.section_down().when(layout=["treetab"])),
    Key([mod, "shift"], "k", lazy.layout.shuffle_up(), lazy.layout.section_up().when(layout=["treetab"])),
    Key([mod, "shift"], "space", lazy.layout.toggle_split(), desc="Toggle split"),

    # Treetab & Resize
    Key([mod, "shift"], "a", add_treetab_section, desc='Prompt add section'),
    Key([mod], "equal", lazy.layout.grow_left().when(layout=["bsp", "columns"]), lazy.layout.grow().when(layout=["monadtall", "monadwide"])),
    Key([mod], "minus", lazy.layout.grow_right().when(layout=["bsp", "columns"]), lazy.layout.shrink().when(layout=["monadtall", "monadwide"])),
    Key([mod, "control"], "h", lazy.layout.grow_left()),
    Key([mod, "control"], "l", lazy.layout.grow_right()),
    Key([mod, "control"], "j", lazy.layout.grow_down()),
    Key([mod, "control"], "k", lazy.layout.grow_up()),
    Key([mod], "n", lazy.layout.normalize()),
    Key([mod], "m", lazy.layout.maximize()),
    Key([mod], "t", lazy.window.toggle_floating()),
    Key([mod], "f", maximize_by_switching_layout(), lazy.window.toggle_fullscreen()),
    Key([mod, "shift"], "m", minimize_all()),

    # Monitores
    Key([mod], "period", lazy.next_screen()),
    Key([mod], "comma", lazy.prev_screen()),

    # Atajo para cambiar el tema al vuelo
    Key(
                [mod, "shift"], "t", 
        lazy.spawn(os.path.expanduser("~/.config/qtile/theme_switcher.sh")), 
            desc="Cambiar Tema Dinámicamente Qtile y Alacritty"
    ),
        
    
    # Dmenu/Rofi Chord
    KeyChord([mod], "p", [
        Key([], "h", lazy.spawn("dm-hub -r")),
        Key([], "a", lazy.spawn("dm-sounds -r")),
        Key([], "b", lazy.spawn("dm-setbg -r")),
        Key([], "c", lazy.spawn("dtos-colorscheme -r")),
        Key([], "e", lazy.spawn("dm-confedit -r")),
        Key([], "i", lazy.spawn("dm-maim -r")),
        Key([], "k", lazy.spawn("dm-kill -r")),
        Key([], "m", lazy.spawn("dm-man -r")),
        Key([], "n", lazy.spawn("dm-note -r")),
        Key([], "o", lazy.spawn("dm-bookman -r")),
        Key([], "p", lazy.spawn("rofi-pass")),
        Key([], "q", lazy.spawn("dm-logout -r")),
        Key([], "r", lazy.spawn("dm-radio -r")),
        Key([], "s", lazy.spawn("dm-websearch -r")),
        Key([], "t", lazy.spawn("dm-translate -r")),
        Key([], "u", lazy.spawn("dm-music -r")),
    ])
]

# Vincular Workspaces a las teclas numéricas
for i in groups:
    keys.extend([
        Key([mod], i.name, lazy.group[i.name].toscreen(), desc=f"Switch to group {i.name}"),
        Key([mod, "shift"], i.name, lazy.window.togroup(i.name, switch_group=False), desc=f"Move window to group {i.name}"),
    ])
