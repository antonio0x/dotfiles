-- HyDE loader. This must stay at the very top of the file.
--
-- HyDE's engine lives in ~/.local/share/hypr/hyde.lua and is reinstalled on
-- every HyDE update; nothing in this file is ever overwritten by it. Loading it
-- here brings up HyDE's binds, window rules, animations and workflows first,
-- and everything below overrides them -- which is how HyDE expects a user
-- config to sit. A bind counts as the same one only when its flags match, so
-- an override needs the same flag table, not just the same keys.
if not hyde then
	local share = os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share")
	local entry = share .. "/hypr/hyde.lua"
	local handle = io.open(entry, "r")
	if not handle then
		error("HyDE is not installed at " .. entry .. ". Run install.sh -r, or remove this block.")
	end
	handle:close()
	dofile(entry)
end

-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Positions are AUTO on purpose. A hardcoded "0x1080" for the laptop leaves a
-- 1920x1080 hole at the top of the virtual layout whenever the external screen
-- is unplugged -- the laptop floats at y=1080 with nothing above it. Anything
-- that composites over the whole layout instead of a single output (flameshot's
-- capture overlay, most notably) then renders the screen squashed into half its
-- height with grey filling the empty region.
--
-- With auto, the first connected monitor always lands at (0,0), and HDMI slots
-- in above it only when it is actually present.
hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto-up", -- external monitor above the laptop when connected
	scale = 1,
})

-- Fallback for anything not listed above.
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "ghostty"
local fileManager = "dolphin"
local menu = "walker"
local browser = "brave-origin"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
	-- Forzar modo oscuro en aplicaciones de GNOME/GTK y QT
	hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'")

	-- Only what HyDE does NOT already start.
	--
	-- HyDE's start_up.lua launches the bar, dunst, the wallpaper daemon,
	-- hypridle, hyprsunset, both cliphist watchers, wl-clip-persist, the polkit
	-- agent and the bluetooth applet -- each as its own systemd unit through
	-- `hyde-shell app`. Starting them here as well produced two of everything:
	-- two waybars fighting for the same layer, two dunst instances racing for the
	-- notification bus, duplicate clipboard entries. The list HyDE owns is in
	-- ~/.local/share/hypr/lua/variables.lua under `hc.start.*`.

	-- walker 2.x exits immediately when launched plain, so every SUPER+R was
	-- cold-starting the binary. Service mode keeps it resident and instant.
	hl.exec_cmd("walker --gapplication-service &")

	-- elephant is walker's backend: without it every provider returns nothing.
	hl.exec_cmd("systemctl --user start elephant.service")

	-- Flameshot daemon -- this is what puts the icon in the waybar tray. v14 is
	-- built against Qt6 with native Wayland support and captures through the
	-- Hyprland portal, so it does not need XWayland here.
	hl.exec_cmd("flameshot &")

	-- Safety net for the daemons HyDE is supposed to own. `hyprctl reload` does
	-- not re-fire hyprland.start, so HyDE's startup could not be verified from a
	-- running session -- and a first login with no clipboard, no notifications
	-- and no idle lock is not a thing to find out about afterwards. Each of these
	-- exits immediately when HyDE already brought the daemon up.
	hl.exec_cmd("ensure-daemon dunst -- dunst")
	hl.exec_cmd("ensure-daemon hypridle -- hypridle")
	hl.exec_cmd("ensure-daemon hyprsunset -- hyprsunset")
	hl.exec_cmd("ensure-daemon blueman-applet -- blueman-applet")
	hl.exec_cmd("ensure-daemon -f 'polkit.*authentication-agent' -- /usr/lib/polkit-kde-authentication-agent-1")
	hl.exec_cmd("ensure-daemon -f 'wl-paste --type text' -- wl-paste --type text --watch cliphist store")
	hl.exec_cmd("ensure-daemon -f 'wl-paste --type image' -- wl-paste --type image --watch cliphist store")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Make Qt applications (dolphin, and anything KDE-based) follow the GTK theme
-- instead of falling back to stock Breeze. libqgtk3.so ships with qt6-base, so
-- this needs no qt5ct/qt6ct install -- Qt reads the same Adwaita-dark, the same
-- icons and the same font as every GTK app.
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

-- Cursor consistency across GTK, Qt and XWayland clients.
hl.env("XCURSOR_THEME", "catppuccin-latte-blue-cursors")

-- Notification font, exported rather than left to config.toml alone.
--
-- HyDE's dunst generator builds "<font> <size>,JetBrainsMono Nerd Font <size>".
-- With a single bare family that becomes "Cantarell 11,..." -- Pango reads the
-- digits as part of the family name, finds nothing, and falls all the way back
-- to Noto Sans Mono. Naming both families keeps the string valid.
--
-- It lives here because the generator reads these as environment variables and
-- only falls back to config.toml through HyDE's config watcher, which runs at
-- login. Any theme switch mid-session regenerates dunstrc, and without these
-- the font reverted to an unsubstituted "Cantarell Cantarell_SIZE" placeholder.
hl.env("NOTIFICATION_FONT", "Adwaita Sans, JetBrainsMono Nerd Font")
hl.env("NOTIFICATION_FONT_SIZE", "11")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/

-----------------------
---- LOOK AND FEEL ----
-----------------------
-- Look and feel is HyDE's now.
--
-- What used to sit here was a generated block written by the `theme` script --
-- script -- gaps, rounding, border colours, opacity, blur and shadow. Because
-- this file loads after HyDE, those values overrode HyDE's, and the result was
-- three palettes on one screen at once: waybar and rofi coloured from the HyDE
-- theme, notifications coloured from the wallpaper by wallbash, and the window
-- borders coloured by `theme`. Nothing was broken, but nothing matched either.
--
-- HyDE derives all of it from the active theme and wallpaper (see
-- ~/.local/share/hypr/lua/dynamic.lua), so the fix is to set none of it here.
-- The `theme` script is still installed and still works; it simply no longer
-- has a key bound to it, because HyDE uses the same keys for the same jobs.
--
-- Geometry stays here, and colours do not. HyDE's Lua engine sets no gaps, no
-- rounding and no border_size -- `dynamic.lua` only pushes the palette -- so
-- removing this block outright left Hyprland's raw defaults: rounding 0 and no
-- gaps at all. The numbers below are read from the active theme's hypr.theme,
-- which is where HyDE keeps them for the hyprlang path, so switching themes
-- moves the geometry too. If that file is missing or unreadable the fallbacks
-- are HyDE's own Catppuccin Mocha values.
local function theme_geometry()
	local geo = { gaps_in = 3, gaps_out = 8, border_size = 2, rounding = 10 }
	local dir = os.getenv("HYDE_THEME_DIR")
	if not dir then
		local state = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
		local f = io.open(state .. "/hyde/staterc", "r")
		if f then
			local name = f:read("*a"):match('HYDE_THEME="([^"]+)"')
			f:close()
			if name then
				dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config"))
					.. "/hyde/themes/" .. name
			end
		end
	end
	if not dir then
		return geo
	end
	local f = io.open(dir .. "/hypr.theme", "r")
	if not f then
		return geo
	end
	local body = f:read("*a")
	f:close()
	for key in pairs(geo) do
		local v = body:match("%f[%w]" .. key .. "%s*=%s*(%d+)")
		if v then
			geo[key] = tonumber(v)
		end
	end
	return geo
end

local geo = theme_geometry()

hl.config({
	general = {
		layout = "dwindle",
		gaps_in = geo.gaps_in,
		gaps_out = geo.gaps_out,
		border_size = geo.border_size,
	},
	decoration = {
		rounding = geo.rounding,
		-- Opacity, blur and shadow are HyDE's; only the shape is set here.
		blur = {
			enabled = true,
			size = 5,
			passes = 2,
			vibrancy = 0.1,
		},
	},
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

-- Single misc block. There used to be a second one earlier in the file
-- setting these same keys to different values; whichever loaded last silently
-- won, which is exactly the kind of thing you chase for an hour.
hl.config({
	misc = {
		-- The random quote drawn over the wallpaper on an empty workspace
		-- ("This will never get into Hyprland" - Flafy, and friends).
		disable_splash_rendering = true,

		-- The Hyprland logo / anime mascot drawn behind everything.
		disable_hyprland_logo = true,

		-- -1 keeps the default wallpaper off entirely; hyprpaper draws instead.
		force_default_wallpaper = -1,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		-- Two layouts, toggled with SUPER+SPACE. Order matters: the FIRST is
		-- what the session starts on. Plain "latam" keeps dead keys, which is
		-- what you want for á/é/ñ; use "latam(nodeadkeys)" if the dead quote
		-- gets in the way while coding.
		kb_layout = "us,latam",
		kb_variant = ",",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

-- The 3-finger horizontal swipe now comes from HyDE with the same effect.
-- Declaring it here as well made Hyprland warn that one gesture shadows the
-- other, and the duplicate was the one being discarded.

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
-- Session exit. wlogout was never installed, so this fell through to
-- `hyprctl dispatch exit` and killed the session with no confirmation. It now
-- opens `power-menu`, a walker picker (lock / suspend / logout / reboot /
-- shutdown) built on the same pattern as the other pickers here -- no new
-- package, and nothing destructive one keystroke away.
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("power-menu"))

-- Same menu on a single-letter key, for when both hands are on the keyboard.
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("power-menu"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- SUPER + SHIFT + W is HyDE's wallpaper picker now (same key).

-- Terminal music player: ncmpcpp over a cava spectrum in one zellij window.
-- SHIFT is deliberate here; plain SUPER + M exits the Hyprland session.
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("music"))

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + I", hl.dsp.layout("togglesplit")) -- dwindle only

-- Fullscreen. There was no fullscreen bind at all: pseudo (SUPER + P),
-- togglesplit (SUPER + I) and float (SUPER + V) were the only window states
-- reachable from the keyboard. "fullscreen" takes the whole monitor; "maximized"
-- fills the usable area instead, so waybar and the gaps stay visible.
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

-- Pin a floating window so it follows you across workspaces.
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin())

-- Move focus with mainMod + arrow keys
-- A homogeneous hjkl row: every direction costs the same one modifier. The lock
-- used to hold SUPER+L, which pushed "focus right" onto SUPER+ALT+L and made one
-- of the four directions cost an extra key.
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move the focused window along the same row, one SHIFT away from the focus
-- keys. This only existed inside the `manage` submap, which made the most
-- common window operation a two-step. SHIFT + L is deliberately absent: it is
-- the lock, and the submap still covers "move right".
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))

-- Back to the window you came from -- the alt-tab of a tiling WM.
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ last = true }))

hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("lock"))

-- Clipboard history picker (cliphist through walker's dmenu mode).
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("clipboard-history"))

-- Walker providers that were already configured but had no key: the window
-- switcher, the symbol/emoji picker and the bluetooth device list. Each one is
-- reachable by typing its prefix into SUPER + R ($ . and the provider list),
-- but a direct key skips the two-step.
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("walker --provider windows"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("walker --provider symbols"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("walker --provider bluetooth"))

-- Screen colour picker; copies hex and previews the swatch in a notification.
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("color-picker"))

-- Theme switching is HyDE's: SUPER + SHIFT + T opens its theme menu on the
-- same key, and SUPER + SHIFT + R opens the wallbash menu.

-- Cycling wallpapers is SUPER + ALT + Left/Right, from HyDE.

-- Rebuilding the palette from the wallpaper is what wallbash does on every
-- wallpaper change, so there is nothing left to trigger by hand.

-- WINDOW MANAGEMENT SUBMAP
--
-- A submap is a temporary keymap: while it is active, these bindings replace
-- the global ones, so single letters can be used without a modifier. waybar's
-- `hyprland/submap` module renders the active submap's name, which is what
-- tells you you are in it.
--
-- Every path out is bound (escape, q, Return) -- a submap with no exit strands
-- the keyboard until `hyprctl dispatch submap reset` is run from elsewhere.
hl.bind(mainMod .. " + A", hl.dsp.submap("manage"))

hl.define_submap("manage", function()
	-- hjkl resizes, repeating so holding a key keeps growing the window.
	hl.bind("h", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
	hl.bind("l", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
	hl.bind("k", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
	hl.bind("j", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })

	-- Arrows do the same, for when muscle memory has not caught up.
	hl.bind("left", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
	hl.bind("right", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })

	-- SHIFT + hjkl moves the window through the tree instead of resizing it.
	hl.bind("SHIFT + h", hl.dsp.window.move({ direction = "left" }))
	hl.bind("SHIFT + l", hl.dsp.window.move({ direction = "right" }))
	hl.bind("SHIFT + k", hl.dsp.window.move({ direction = "up" }))
	hl.bind("SHIFT + j", hl.dsp.window.move({ direction = "down" }))

	-- Toggle floating without leaving the submap.
	hl.bind("f", hl.dsp.window.float({ action = "toggle" }))

	-- Exits.
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("q", hl.dsp.submap("reset"))
	hl.bind("Return", hl.dsp.submap("reset"))
end)

-- Manual warm-screen override on top of hyprsunset's schedule.
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("night-mode toggle"))

-- Notifications. dunst is the daemon here, so dunstctl is the whole control
-- surface: pop the last notification back up, clear the stack, or mute it.
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("dunstctl close-all"))
hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd("dunstctl set-paused toggle"))

-- Obsidian: the vault is wired into Neovim with its own keymap set, so the app
-- earns a key of its own instead of a launcher round-trip.
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian"))

-- Hide waybar for a screenshot or a recording. The documented `killall -SIGUSR1
-- waybar` does nothing on 0.15.0 -- the layer surface stays mapped at full size
-- -- so the script stops and starts the bar instead.
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("waybar-toggle"))

-- Cycle keyboard layout (us <-> latam). "all" covers every attached keyboard,
-- so the laptop board and an external one never drift out of sync.
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("keyboard-layout toggle"))

-- Screenshots.
--
-- Flameshot owns bare Print because annotating is the common case: arrows and
-- boxes on a bug report are worth the extra second of UI.
hl.bind("Print", hl.dsp.exec_cmd("flameshot gui"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("flameshot full -c -p " .. os.getenv("HOME") .. "/Pictures/Screenshots"))

-- grim/slurp keeps the instant path: no UI, no toolbar, straight to the
-- clipboard. For when you already know exactly what you want.
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("screenshot region"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("screenshot window"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("screenshot screen"))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Flameshot's capture overlay must float at the origin. Tiled, it gets sized
-- to a tile and the selection coordinates no longer match the screen.
hl.window_rule({
	name = "flameshot-overlay",
	match = { class = "flameshot" },

	float = true,
	move = "0 0",
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- The terminal music player floats at a fixed size. Tiled, cava's spectrum gets
-- squeezed to whatever the layout leaves over and stops reading as a graph.
-- Terminals get their own opacity. HyDE's global 0.90/0.75 is tuned for
-- browsers and file managers, where a wallpaper showing through is decoration.
-- In a terminal it lands behind the text you are reading, so this pulls the
-- focused window close to opaque and keeps a hint of the desktop behind it.
hl.window_rule({
	name = "terminal-opacity",
	match = { class = "^com\\.mitchellh\\.ghostty$" },

	opacity = "0.96 0.90",
})

hl.window_rule({
	name = "music-player",
	match = { class = "^com\\.mitchellh\\.ghostty\\.Music$" },

	float = true,
	size = "1400 900",
	center = true,
})
