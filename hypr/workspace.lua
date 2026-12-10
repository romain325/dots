local vars = require("variables")

hl.on("hyprland.start", function()
	hl.dsp.exec_cmd("spotify", { workspace = 7, silent = true })
end)

--
-- hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })
-- hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })
-- hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })
--
-- hl.dsp.exec_cmd(vars.term, { workspace = 2, silent = true })
--
-- hl.dsp.exec_cmd(vars.browser, { workspace = 3, silent = true })
-- hl.dsp.exec_cmd(vars.browser, { workspace = 6, silent = true })
--
-- hl.dsp.exec_cmd("spotify", { workspace = 7, silent = true })
