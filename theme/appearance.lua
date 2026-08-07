-- Read pywal colors from cache
local function read_pywal_colors()
    local colors = {}
    local wal_file = os.getenv("HOME") .. "/.cache/wal/colors-hyprland"
    local f = io.open(wal_file, "r")
    if f then
        for line in f:lines() do
            local var, val = line:match("%$([%w_]+)%s*=%s*(.+)")
            if var and val then
                colors[var] = val
            end
        end
        f:close()
    end
    return colors
end

local wal = read_pywal_colors()

hl.config({
  general = {
    gaps_in = 2,
    gaps_out = 10,
    border_size = 0,
    col = {
      active_border = wal.color9 or "rgba(255,255,255,1)",
      inactive_border = wal.color5 or "rgba(128,128,128,1)",
    },
    resize_on_border = true,
    layout = "dwindle",
    allow_tearing = false,
  },

  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    fullscreen_opacity = 1,
    blur = {
      enabled = true,
      size = 3,
      passes = 5,
      ignore_opacity = true,
      xray = false,
      popups = true,
    },
    shadow = {
      enabled = true,
      range = 15,
      render_power = 5,
      color = "rgba(0,0,0,.5)",
    },
  },

  xwayland = {
    force_zero_scaling = true,
  },

  animations = {
    enabled = true,
  },
})

hl.curve("fluid", { type = "bezier", points = { { 0.15, 0.85 }, { 0.25, 1 } } })
hl.curve("snappy", { type = "bezier", points = { { 0.3, 1 }, { 0.4, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "fluid", style = "popin 5%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.5, bezier = "snappy" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "snappy" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.7, bezier = "snappy", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, bezier = "fluid", style = "slidefadevert -35%" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "snappy", style = "popin 70%" })

-- Wofi blur
hl.layer_rule({ match = { namespace = "^wofi$" }, blur = true, ignore_alpha = 0.5 })

-- Waybar blur
hl.layer_rule({ match = { namespace = "^waybar$" }, blur = true, ignore_alpha = 0.5 })

-- Swaync blur
hl.layer_rule({ match = { namespace = "^swaync-control-center$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^swaync-notification-window$" }, blur = true, ignore_alpha = 0.3 })

-- Swayosd blur
hl.layer_rule({ match = { namespace = "^swayosd$" }, blur = true, ignore_alpha = 0.5 })

-- Quickshell blur
hl.layer_rule({ match = { namespace = "^quickshell-bar$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^quickshell-launcher$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^quickshell-control-center$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^quickshell-power-menu$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^quickshell-settings$" }, blur = true, ignore_alpha = 0.3 })
hl.layer_rule({ match = { namespace = "^quickshell-theme-switcher$" }, blur = true, ignore_alpha = 0.3 })

-- Slurp selection: disable animation so grim doesn't capture the overlay
hl.layer_rule({ match = { namespace = "^selection$" }, no_anim = true })
