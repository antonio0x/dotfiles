from libqtile import layout
from libqtile.config import Match
from core.colors import colors

layout_theme = {
    "border_width": 2,
    "margin": 12,
    "border_focus": colors[8],
    "border_normal": colors[0]
}

layouts = [
    layout.MonadTall(**layout_theme),
    layout.MonadWide(**layout_theme),
    layout.Tile(**layout_theme),
    layout.Max(**layout_theme),
]

floating_layout = layout.Floating(
    border_focus=colors[8],
    border_width=2,
    float_rules=[
        *layout.Floating.default_float_rules,
        Match(wm_class="confirmreset"),
        Match(wm_class="dialog"),
        Match(wm_class="download"),
        Match(wm_class="error"),
        Match(wm_class="file_progress"),
        Match(wm_class='kdenlive'),
        Match(wm_class="makebranch"),
        Match(wm_class="maketag"),
        Match(wm_class="notification"),
        Match(wm_class='pinentry-gtk-2'),
        Match(wm_class="ssh-askpass"),
        Match(wm_class="toolbar"),
        Match(wm_class="Yad"),
        Match(title="branchdialog"),
        Match(title='Confirmation'),
        Match(title="pinentry"),
        Match(title='Qalculate!'),
        Match(title="tastycharts"),
        Match(title="tastytrade"),
        Match(title="tastytrade - Portfolio Report"),
        Match(wm_class="tasty.javafx.launcher.LauncherFxApp"),
    ]
)
