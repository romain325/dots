local vars = require("variables")

hl.exec_cmd(vars.hypr_conf .. "/scripts/monitor-profile.sh apply")

hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })
hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })
hl.dsp.exec_cmd(vars.term, { workspace = 1, silent = true })

hl.dsp.exec_cmd(vars.term, { workspace = 2, silent = true })

hl.dsp.exec_cmd(vars.browser, { workspace = 3, silent = true })
hl.dsp.exec_cmd(vars.browser, { workspace = 6, silent = true })

hl.dsp.exec_cmd("spotify", { workspace = 7, silent = true })
