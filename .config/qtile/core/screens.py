import subprocess
from libqtile import bar, qtile, widget
from libqtile.config import Screen
from core.colors import colors
from core.settings import IS_WAYLAND, myTerm

widget_defaults = dict(
    font="JetBrainsMono Nerd Font Bold",
    fontsize=14,
    padding=0,
    background=colors[0]
)

extension_defaults = widget_defaults.copy()

def tray_widget():
    if IS_WAYLAND:
        return widget.StatusNotifier(padding=6)
    else:
        return widget.Systray(padding=6)

def init_widgets_list(include_tray=True):
    widgets_list = [
        widget.Spacer(length=8),
        widget.Image(
            filename="~/.config/qtile/icons/debian.svg",
            scale="False",
            mouse_callbacks={'Button1': lambda: qtile.cmd_spawn("qtilekeys-yad")},
        ),
        widget.Prompt(font="JetBrainsMono Nerd Font", fontsize=14, foreground=colors[1]),
        widget.GroupBox(
            fontsize=20, margin_y=5, margin_x=10, padding_y=5, padding_x=2,
            borderwidth=3, active=colors[8], inactive=colors[9],
            rounded=False, highlight_color=colors[0], highlight_method="line",
            this_current_screen_border=colors[5], this_screen_border=colors[4],
            other_current_screen_border=colors[7], other_screen_border=colors[4],
        ),
        widget.TextBox(text='|', font="JetBrainsMono Nerd Font", foreground=colors[9], padding=2, fontsize=14),
        widget.LaunchBar(
            progs=[("🦁", "brave-browser", "Brave"), ("🚀", "ghostty", "Ghostty"),
                   ("📁", "pcmanfm", "PCManFM"), ("🎸", "vlc", "VLC")],
            fontsize=16, padding=15, foreground=colors[3],
        ),
        widget.TextBox(text='|', font="JetBrainsMono Nerd Font", foreground=colors[9], padding=2, fontsize=14),
        widget.CurrentLayout(foreground=colors[2], padding=5),
        widget.TextBox(text='|', font="JetBrainsMono Nerd Font", foreground=colors[9], padding=2, fontsize=14),
        widget.WindowName(foreground=colors[6], padding=8, max_chars=40, width = bar.CALCULATED),
            widget.Spacer(),
            widget.GenPollText(
            update_interval=300,
                func = lambda: subprocess.check_output("lsb_release -sd", shell=True, text=True).strip(), # Añadido .strip() para limpiar saltos de línea ocultos
            foreground=colors[6], padding=8, fmt='{}',
        ),
        widget.CPU(foreground=colors[9], padding=8, format='Cpu: {load_percent}%', mouse_callbacks={'Button1': lambda: qtile.cmd_spawn(myTerm + ' -e htop')}),
        widget.Memory(foreground=colors[8], padding=8, format='{MemUsed: .0f}{mm}', fmt='Mem: {}', mouse_callbacks={'Button1': lambda: qtile.cmd_spawn(myTerm + ' -e htop')}),
        widget.DF(update_interval=60, foreground=colors[5], padding=8, partition='/', format='{uf}{m} free', fmt='Disk: {}', visible_on_warn=False, mouse_callbacks={'Button1': lambda: qtile.cmd_spawn('notify-disk')}),
        widget.Volume(foreground=colors[7], padding=8, fmt='Vol: {}'),
        widget.Clock(foreground=colors[8], padding=8, format="%I:%M %p", mouse_callbacks={'Button1': lambda: qtile.cmd_spawn('notify-date')}),
    ]
    if include_tray:
        widgets_list.extend([tray_widget(), widget.Spacer(length=8)])
    return widgets_list

def init_screens():
    return [
        Screen(top=bar.Bar(widgets=init_widgets_list(include_tray=True), margin=[8, 12, 0, 12], size=30)),
        Screen(top=bar.Bar(widgets=init_widgets_list(include_tray=False), margin=[8, 12, 0, 12], size=30)),
        Screen(top=bar.Bar(widgets=init_widgets_list(include_tray=False), margin=[8, 12, 0, 12], size=30))
    ]

screens = init_screens()
