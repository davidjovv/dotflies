-- ── Keybinds ──────────────────────────────────────────────────────────
-- Converted from keybinds.conf

local mainMod  = "SUPER"
local terminal = "alacritty"
local menu     = "rofi -show drun"

local function bind(keys, dispatcher, opts)
    hl.bind(keys, dispatcher, opts)
end

-- ── App Launchers ─────────────────────────────────────────────────────
bind(mainMod .. " + RETURN",    hl.dsp.exec_cmd(terminal))
bind(mainMod .. " + SPACE",     hl.dsp.exec_cmd(menu))
bind(mainMod .. " + F",         hl.dsp.exec_cmd("nautilus"))
bind(mainMod .. " + B",         hl.dsp.exec_cmd('zen-browser -p "Personal"'))
bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd('zen-browser -p "Socials"'))

-- ── Window Management ─────────────────────────────────────────────────
bind(mainMod .. " + W",         hl.dsp.window.close())
bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())
bind(mainMod .. " + V",         hl.dsp.window.float({ action = "toggle" }))

-- ── Focus / Move Windows (arrow keys) ─────────────────────────────────
for _, dir in ipairs({ "left", "right", "up", "down" }) do
    bind(mainMod .. " + " .. dir,             hl.dsp.focus({ direction = dir }))
    bind(mainMod .. " + SHIFT + " .. dir,     hl.dsp.window.move({ direction = dir }))
end

-- ── Workspaces ────────────────────────────────────────────────────────
for i = 1, 9 do
    bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- ── Mouse Bindings ────────────────────────────────────────────────────
bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ── Screen Lock ───────────────────────────────────────────────────────
bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- ── Media / Hardware Keys ─────────────────────────────────────────────
local el = { locked = true, repeating = true }
bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), el)
bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      el)
bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     el)
bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   el)
bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  el)
bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  el)

-- ── Screenshots ───────────────────────────────────────────────────────
bind(mainMod .. " + S",         hl.dsp.exec_cmd("hyprshot -m region"))
bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m output -m active"))

-- ── Playerctl ─────────────────────────────────────────────────────────
local l = { locked = true }
bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       l)
bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), l)
bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   l)
