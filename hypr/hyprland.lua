require("input")
local vars = require("variables")

hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")

hl.exec_cmd(vars.dyn_layout)
hl.exec_cmd(vars.notif)
hl.exec_cmd("swaybg -o * -i " .. os.getenv("HOME") .. "/.config/wallpapers/orion.jpg -m fill &")
hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

hl.config({
	ecosystem = {
		enforce_permissions = true,
	},
})
hl.permission({
	binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland",
	type = "screencopy",
	mode = "allow",
})

require("default")

require("bindings")
require("clipboard")
require("spotify")
require("workspace")
