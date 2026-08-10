local xdg_conf = os.getenv("XDG_CONFIG_HOME")
if not xdg_conf then
	xdg_conf = os.getenv("HOME") .. "/.config"
end

local vars = {
	mod = "SUPER",
	shift = "SUPER + SHIFT",
	term = "kitty",
	fileManager = "yazi",
	menu = "rofi -theme $HOME/.config/hypr/style/rofi.rasi",
	lock = "hyprlock",
	dyn_layout = "$HOME/.config/hypr/scripts/dynamic-layout.sh",
	notif = "dunst",
	volume = "$HOME/.config/hypr/scripts/volume",
	browser = "firefox",
	xdg_conf = xdg_conf,
	hypr_conf = xdg_conf .. "/hypr",

	resizeFactor = 40,
}
return vars
