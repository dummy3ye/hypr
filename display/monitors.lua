-- Catch-all for eDP-1 when running standalone
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })

-- Multi-monitor arrangement override
hl.monitor({ output = "eDP-1", mode = "1920x1080@60", position = "0x0", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@100", position = "1920x0", scale = 1, transform = 2 })
