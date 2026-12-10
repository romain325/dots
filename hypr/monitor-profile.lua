-- Monitor profiles: monitors/<name>.profile.lua, selected one persisted in a state file.
-- Applied at config load (rules exist before monitors are created, survive reloads)
-- and re-applied by scripts/monitor-profile.sh (rofi picker) via `hyprctl eval`.
local vars = require("variables")

local state_home = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/share")
local state_file = state_home .. "/hypr-custom/monitor-profile"
local profile_dir = vars.hypr_conf .. "/monitors"

local read_selected_profile = function()
	local f = io.open(state_file, "r")
	if not f then
		return "default"
	end
	local name = f:read("*l")
	f:close()
	return (name and name ~= "") and name or "default"
end

local profile_path = function(name)
	return profile_dir .. "/" .. name .. ".profile.lua"
end

local apply_selected_profile = function()
	-- A missing/broken profile must not abort the rest of the config: fall back to default.
	if not pcall(dofile, profile_path(read_selected_profile())) then
		dofile(profile_path("default"))
	end
end

apply_selected_profile()
