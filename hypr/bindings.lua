local vars = require("variables")
local mod = vars.mod
local shift = vars.shift

hl.bind(mod .. " + Q", hl.dsp.exec_cmd(vars.term))

hl.bind(mod .. " + C", hl.dsp.window.close())
hl.bind(shift .. " + C", hl.dsp.window.kill())

hl.bind(mod .. " + E", hl.dsp.exec_cmd(vars.term .. " " .. vars.fileManager))
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + R", hl.dsp.exec_cmd(vars.menu))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
hl.bind(shift .. " + J", hl.dsp.layout("togglesplit"))

hl.bind(mod .. " + D", hl.dsp.exec_cmd(vars.menu .. " -show drun"))
hl.bind(shift .. " + L", hl.dsp.exec_cmd(vars.lock))
hl.bind(shift .. " + I", hl.dsp.exec_cmd(vars.dyn_layout .. " toggle"))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())

hl.bind(mod .. " + left", hl.dsp.window.resize({ x = -vars.resizeFactor, y = 0, relative = true }))
hl.bind(mod .. " + right", hl.dsp.window.resize({ x = vars.resizeFactor, y = 0, relative = true }))
hl.bind(mod .. " + up", hl.dsp.window.resize({ x = 0, y = -vars.resizeFactor, relative = true }))
hl.bind(mod .. " + down", hl.dsp.window.resize({ x = 0, y = vars.resizeFactor, relative = true }))

hl.bind(mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(mod .. " + ampersand", hl.dsp.focus({ workspace = 1 }))
hl.bind(mod .. " + eacute", hl.dsp.focus({ workspace = 2 }))
hl.bind(mod .. " + quotedbl", hl.dsp.focus({ workspace = 3 }))
hl.bind(mod .. " + apostrophe", hl.dsp.focus({ workspace = 4 }))
hl.bind(mod .. " + parenleft", hl.dsp.focus({ workspace = 5 }))
hl.bind(mod .. " + minus", hl.dsp.focus({ workspace = 6 }))
hl.bind(mod .. " + egrave", hl.dsp.focus({ workspace = 7 }))
hl.bind(mod .. " + underscore", hl.dsp.focus({ workspace = 8 }))
hl.bind(mod .. " + ccedilla", hl.dsp.focus({ workspace = 9 }))
hl.bind(mod .. " + agrave", hl.dsp.focus({ workspace = 10 }))

hl.bind(shift .. " + ampersand", hl.dsp.window.move({ workspace = 1 }))
hl.bind(shift .. " + eacute", hl.dsp.window.move({ workspace = 2 }))
hl.bind(shift .. " + quotedbl", hl.dsp.window.move({ workspace = 3 }))
hl.bind(shift .. " + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind(shift .. " + parenleft", hl.dsp.window.move({ workspace = 5 }))
hl.bind(shift .. " + minus", hl.dsp.window.move({ workspace = 6 }))
hl.bind(shift .. " + egrave", hl.dsp.window.move({ workspace = 7 }))
hl.bind(shift .. " + underscore", hl.dsp.window.move({ workspace = 8 }))
hl.bind(shift .. " + ccedilla", hl.dsp.window.move({ workspace = 9 }))
hl.bind(shift .. " + agrave", hl.dsp.window.move({ workspace = 10 }))

hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(shift .. " + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(vars.volume .. " up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(vars.volume .. " down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(vars.volume .. " mute"), { locked = true, repeating = true })
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp -d)" - | wl-copy'))
hl.bind(shift .. "  + P", hl.dsp.exec_cmd(vars.hypr_conf .. "/scripts/monitor-profile.sh"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd(vars.xdg_conf .. "/wallpaper.sh"))
