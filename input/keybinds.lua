mainMod = "SUPER"

local caelestiaMode = (function()
    local f = io.open("/tmp/.caelestia-mode", "r")
    if not f then return false end
    f:close()
    return true
end)()

-- system
hl.bind(mainMod .. " + CTRL + SHIFT + SLASH", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind(mainMod .. " + SLASH", hl.dsp.exec_cmd("wlogout -p layer-shell"))
-- hyprctl
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + TAB + M", hl.dsp.exit())

-- applications launch direct
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + x", hl.dsp.exec_cmd("alacritty"))

-- hyprland window management
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())       -- dwindle
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
-- window focusing
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
-- window movement
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
-- layout management
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) -- dwindle-- hyprland window management

-- hyprland plugins keybinds
-- scrolloverview
hl.bind("SUPER + g", function()
    hl.plugin.scrolloverview.overview("toggle all")
end)


if not caelestiaMode then
    hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi"))
    hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
    hl.bind("F9", hl.dsp.exec_cmd("hyprlock"))
    hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-waybar.sh"))
    hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper/wallpaper.sh"))
end

if caelestiaMode then
    hl.bind(mainMod .. " + R", hl.dsp.global("caelestia:launcher"), { release = true })
    hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.global("caelestia:session"))
    hl.bind(mainMod .. " + period", hl.dsp.global("caelestia:nexus"))
    hl.bind(mainMod .. " + comma", hl.dsp.global("caelestia:dashboard"))
    hl.bind(mainMod .. " + U", hl.dsp.global("caelestia:sidebar"))
    hl.bind(mainMod .. " + CTRL + S", hl.dsp.global("caelestia:utilities"))
    hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.global("caelestia:showall"))

    -- Caelestia lock / wallpaper (replaces the classic binds gated above)
    hl.bind(mainMod .. " + SHIFT + L", hl.dsp.global("caelestia:lock"))
    hl.bind("F9", hl.dsp.global("caelestia:lock"))
    hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("caelestia wallpaper -r $HOME/wallpapers/walls"))
    -- Volume / brightness (Caelestia OSD reacts automatically)
    hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"),
        { locked = true, repeating = true })
    hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"),
        { locked = true, repeating = true })
    hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true })
    hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"),
        { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"),
        { locked = true, repeating = true })
end

-- mouse Bindings
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- audio control : works in both mode
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- scripts
hl.bind(mainMod .. " + CTRL + T", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-transparency.sh"))

-- screenshot tool
hl.bind(mainMod .. " + S",
    hl.dsp.exec_cmd(
        [[bash -c 'FILE="$HOME/Pictures/screenshots/SS$(date +%Y-%m-%d_%H-%M-%S).png"; mkdir -p "$(dirname "$FILE")" && grim -o DP-1 "$FILE" && wl-copy < "$FILE"']]))
hl.bind(mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd(
        [[bash -c 'GEOM=$(slurp) && [ -z "$GEOM" ] && exit 1; sleep 0.05; FILE="$HOME/Pictures/screenshots/SS$(date +%Y-%m-%d_%H-%M-%S).png"; mkdir -p "$(dirname "$FILE")" && grim -g "$GEOM" "$FILE" && wl-copy --type image/png < "$FILE"']]))


















-- why ??

hl.bind(mainMod .. " + SHIFT + CTRL + B", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggles/toggle-compact.sh"))
-- Use the 'non_consuming' or pass a direct dispatcher bypass string if using wtype
hl.bind(mainMod .. "+ C", hl.dsp.exec_cmd("wtype c"), { non_consuming = true })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("wtype C"), { non_consuming = true })





















------------------------------------------------ dead codes --------------------------------------------------


-- Split Ratio / Master Factor
-- hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd("hyprctl dispatch splitratio -0.05"))
-- hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprctl dispatch splitratio 0.05"))

-- Resize Window (ALT + Arrows) *DOES'T WORK*
hl.bind(mainMod .. " + ALT + left", hl.dsp.exec_cmd("hyprctl dispatch resizeactive -20 0"))
hl.bind(mainMod .. " + ALT + up", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 -20"))
hl.bind(mainMod .. " + ALT + down", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 20"))
hl.bind(mainMod .. " + ALT + right", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 20 0"))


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
