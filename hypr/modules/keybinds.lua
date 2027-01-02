local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local p = PROGRAMS

local function bind(keys, dispatcher, opts)
    hl.bind(mainMod .. " + " .. keys, dispatcher, opts)
end

-- Program binds
bind("T", hl.dsp.exec_cmd(p.terminal))
bind("E", hl.dsp.exec_cmd(p.fileManager))
bind("R", hl.dsp.exec_cmd(p.menu))
bind("B", hl.dsp.exec_cmd(p.webBrowser))
-- bind("S", ...) waybar/launch.sh: the old .conf bound this, but the script does not exist
bind("F", hl.dsp.window.fullscreen())
bind("L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
bind("X", hl.dsp.exec_cmd(p.powerMenu))

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
bind("C", hl.dsp.window.close())
bind("M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
bind("V", hl.dsp.window.float({ action = "toggle" }))
-- bind("P", hl.dsp.window.pseudo()) -- dwindle
bind("J", hl.dsp.layout("togglesplit")) -- dwindle

-- Move focus with mainMod + arrow keys
for _, dir in ipairs({ "left", "right", "up", "down" }) do
    bind(dir, hl.dsp.focus({ direction = dir }))
end

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    bind(tostring(key),              hl.dsp.focus({ workspace = i }))
    bind("SHIFT + " .. key,          hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
bind("S", hl.dsp.workspace.toggle_special("magic"))
bind("SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
bind("mouse_down", hl.dsp.focus({ workspace = "e+1" }))
bind("mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
bind("mouse:272", hl.dsp.window.drag(),   { mouse = true })
bind("mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
local el = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      el)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     el)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   el)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  el)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  el)

-- Requires playerctl
local l = { locked = true }
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       l)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   l)
