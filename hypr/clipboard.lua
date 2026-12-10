local vars = require("variables")

hl.on("hyprland.start", function()
	hl.exec_cmd("wl-paste --type text --watch cliphist store &")
	hl.exec_cmd("wl-paste --type image --watch cliphist store &")
end)

-- hl.exec_cmd("sh -c 'wl-paste --type text --watch cliphist store &'")
-- hl.exec_cmd("sh -c 'wl-paste --type image --watch cliphist store &'")
-- hl.exec_cmd("wl-paste --type text --watch cliphist store &")
-- hl.exec_cmd("wl-paste --type image --watch cliphist store &")

hl.bind(vars.shift .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
