hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "auto",
	scale = "1",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto-right",
	scale = "1",
})

for i = 1, 10, 1 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = i <= 5 and "eDP-1" or "HDMI-A-1",
	})
	hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(i), monitor = i <= 5 and "eDP-1" or "HDMI-A-1" }))
end
