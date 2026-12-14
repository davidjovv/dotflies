-- ── Hyprland Configuration ────────────────────────────────────────────
-- Converted from hyprland.conf / keybinds.conf

require("keybinds")

hl.monitor({
	output = "DP-3",
	mode = "1920x1080@144",
	position = "auto",
	scale = 1,
	bitdepth = 10,
	cm = "hdr", -- HDR always on (no mode switch on fullscreen)
	sdrbrightness = 2,
	sdrsaturation = 1.1,
})

-- ── Autostart ─────────────────────────────────────────────────────────
hl.on("hyprland.start", function()
	hl.exec_cmd("swaybg -o DP-3 -i ~/Pictures/wallpaper.png -m fill")
	hl.exec_cmd("hyprlock")
	hl.exec_cmd("mako")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("waybar")
	hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")
end)

-- ── Environment ───────────────────────────────────────────────────────
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- ── Look and feel ─────────────────────────────────────────────────────
hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 4,
		border_size = 1,
		col = {
			active_border = "rgba(89b4facc)",
			inactive_border = "rgba(313244aa)",
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 0,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		dim_inactive = true,
		dim_strength = 0.06,

		shadow = {
			enabled = true,
			range = 8,
			render_power = 2,
			color = "rgba(00000055)",
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 2,
			noise = 0.02,
		},
	},

	animations = {
		enabled = true,
	},

	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "master",
	},

	-- Prevent modesets (black screen) when entering/leaving fullscreen
	render = {
		cm_auto_hdr = 0, -- not needed: monitor is always in HDR
		send_content_type = false, -- don't signal game/video content type to the monitor
	},

	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
		disable_hyprland_guiutils_check = true,
	},

	input = {
		kb_layout = "us,mk",
		kb_options = "grp:alt_shift_toggle",
		follow_mouse = 1,
		sensitivity = 0,
		accel_profile = "flat",

		touchpad = {
			natural_scroll = false,
		},
	},
})

-- ── Animations ────────────────────────────────────────────────────────
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 3, bezier = "easeOutQuint" })
hl.animation({ leaf = "border", enabled = true, speed = 2.5, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 2.5, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2, bezier = "quick", style = "popin 95%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "quick", style = "popin 95%" })
hl.animation({ leaf = "fade", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "quick", style = "fade" })

-- ── Layer rules ───────────────────────────────────────────────────────
hl.layer_rule({
	name = "blur-waybar",
	match = { namespace = "waybar" },
	blur = true,
	ignore_alpha = 0.2,
})

hl.layer_rule({
	name = "blur-rofi",
	match = { namespace = "rofi" },
	blur = true,
	ignore_alpha = 0.2,
})

-- ── Workspace rules (smart gaps) ──────────────────────────────────────
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

-- ── Window rules ──────────────────────────────────────────────────────
hl.window_rule({
	name = "no-gaps-wtv1",
	match = { float = false, workspace = "w[tv1]" },
	border_size = 0,
	rounding = 0,
})

hl.window_rule({
	name = "no-gaps-f1",
	match = { float = false, workspace = "f[1]" },
	border_size = 0,
	rounding = 0,
})

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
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
