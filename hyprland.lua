-- Self-contained Hyprland Lua config.
-- Every module is required via its dotted name and resolved relative to
-- this file's directory, so the tree works no matter where it lives.
-- To add a new hyprpm plugin, drop a `<name>.lua` into `modules/` and
-- `require("modules.<name>")` it below.

local function config_dir()
    local source = debug.getinfo(1, "S").source
    local script = source:match("^@(.+)$") or source
    return script:match("^(.*)[/\\][^/\\]*$") or "."
end

local configDir = config_dir()

package.path = configDir .. "/?.lua;" .. configDir .. "/?/init.lua;" .. package.path

-- Core settings
require("core.env")
require("core.misc")

-- Applications and autostart (defines terminal/fileManager/menu used by keybinds)
require("apps.programs")
require("apps.startup")

-- Appearance / theme
require("theme.appearance")

-- Input: device settings and keybindings (keybinds defines mainMod used by workspaces)
require("input.input")
require("input.keybinds")

-- Display: monitors and workspaces
require("display.monitors")
require("display.workspaces")

-- Layout & window management
require("layout.layouts")
require("rules.windowrules")

-- hyprpm plugins
require("plugins.scrolloverview")
-- require("plugins.hyprglass")  -- enable once `hyprpm enable hyprglass`

-- HyprMod managed settings
require("hyprland-gui")
