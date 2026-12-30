-- Default setup
hl.monitor({ output = "DP-1", mode = "2560x1440@165.00Hz", position = "auto", scale = 1 })
hl.monitor({ output = "DP-2", mode = "2560x1440@165.00Hz", position = "auto", scale = 1 })

-- Fallback: any other monitor gets its preferred mode, placed automatically
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
