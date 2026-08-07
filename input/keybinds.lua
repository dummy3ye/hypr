-- See https://wiki.hyprland.org/Configuring/Keywords/ for more

mainMod = "SUPER"

hl.bind(mainMod .. " + CTRL + SHIFT + SLASH", hl.dsp.exec_cmd("systemctl poweroff"))

-- Applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("~/.config/quickshell/scripts/toggle-launcher.sh"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi"))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/quickshell/scripts/toggle-launcher.sh"))
hl.bind(mainMod .. " + x", hl.dsp.exec_cmd("alacritty"))

-- System
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("~/.config/quickshell/scripts/toggle-power-menu.sh"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-waybar.sh"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper/wallpaper.sh"))
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("~/.config/quickshell/scripts/toggle-control-center.sh"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd("~/.config/quickshell/scripts/toggle-settings.sh"))

-- Window Management
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())       -- dwindle
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + CTRL + T", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-transparency.sh"))
hl.bind(mainMod .. " + SHIFT + CTRL + B", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-compact.sh"))

-- Focus (Arrows)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Focus (HJKL)
-- hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
-- hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
-- hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
-- hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move Window (Arrows)
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))

-- Resize Window (ALT + HJKL)
hl.bind(mainMod .. " + ALT + left", hl.dsp.exec_cmd("hyprctl dispatch resizeactive -20 0"))
hl.bind(mainMod .. " + ALT + up", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 -20"))
hl.bind(mainMod .. " + ALT + down", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 20"))
hl.bind(mainMod .. " + ALT + right", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 20 0"))

-- Split Ratio / Master Factor
-- hl.bind(mainMod .. " + SHIFT + LEFT", hl.dsp.exec_cmd("hyprctl dispatch splitratio -0.05"))
-- hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch splitratio 0.05"))

-- Layout Switching
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("hyprctl keyword general:layout dwindle"))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.exec_cmd("hyprctl keyword general:layout master"))

-- Groups
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("hyprctl dispatch togglegroup"))
hl.bind(mainMod .. " + CTRL + G", hl.dsp.exec_cmd("hyprctl dispatch lockactivegroup toggle"))
hl.bind(mainMod .. " + bracketleft", hl.dsp.exec_cmd("hyprctl dispatch changegroupactive b"))
hl.bind(mainMod .. " + bracketright", hl.dsp.exec_cmd("hyprctl dispatch changegroupactive f"))

-- Master layout controls
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("hyprctl dispatch layoutmsg addmaster"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("hyprctl dispatch layoutmsg removemaster"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("hyprctl dispatch layoutmsg swapwithmaster"))

-- Screenshots
hl.bind(mainMod .. " + S",
    hl.dsp.exec_cmd(
        [[bash -c 'FILE="$HOME/Pictures/screenshots/SS$(date +%Y-%m-%d_%H-%M-%S).png"; mkdir -p "$(dirname "$FILE")" && grim -o DP-1 "$FILE" && wl-copy < "$FILE"']]))
hl.bind(mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd(
        [[bash -c 'GEOM=$(slurp) && [ -z "$GEOM" ] && exit 1; sleep 0.05; FILE="$HOME/Pictures/screenshots/SS$(date +%Y-%m-%d_%H-%M-%S).png"; mkdir -p "$(dirname "$FILE")" && grim -g "$GEOM" "$FILE" && wl-copy --type image/png < "$FILE"']]))

-- Mouse Bindings
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Use the 'non_consuming' or pass a direct dispatcher bypass string if using wtype
hl.bind("SUPER + C", hl.dsp.exec_cmd("wtype c"), { non_consuming = true })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("wtype C"), { non_consuming = true })

-- Wlogout
hl.bind("ALT + TAB", hl.dsp.exec_cmd("wlogout -p layer-shell"))

-- Audio (handled by Quickshell OSD)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/quickshell/scripts/volume-up.sh"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/quickshell/scripts/volume-down.sh"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/quickshell/scripts/volume-mute.sh"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Brightness (handled by Quickshell OSD)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("~/.config/quickshell/scripts/brightness-up.sh"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("~/.config/quickshell/scripts/brightness-down.sh"),
    { locked = true, repeating = true })

-- scroll ghingy

-- hyprland.lua
hl.bind("SUPER + g", function()
    hl.plugin.scrolloverview.overview("toggle all")
end)
