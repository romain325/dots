local vars = require("variables")

hl.bind(vars.mod .. " + space", hl.dsp.exec_cmd("handy --toggle-transcription >> /tmp/handy.log 2>&1"), {
	description = "Handy: toggle transcription",
})

hl.on("hyprland.start", function()
	hl.exec_cmd("handy")
end)
