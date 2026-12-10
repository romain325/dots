require("input")
local vars = require("variables")

hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")

local function load_profile_path()
	local p = io.popen([[timeout 2 sh -c '. "$HOME/.profile" >/dev/null 2>&1; printf %s "$PATH"']])
	if not p then
		return
	end
	local path = p:read("*a")
	p:close()
	if path and path ~= "" then
		hl.env("PATH", path)
	end
end
load_profile_path()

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
require("herdr")
require("monitor-profile")
require("workspace")
require("handy")
