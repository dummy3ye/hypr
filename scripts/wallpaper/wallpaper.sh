#!/bin/bash
WALLPAPER_DIR="$HOME/wallpapers/walls"
CACHE_DIR="$HOME/.cache/wallpaper-thumbs"

~/.config/hypr/scripts/wallpaper/cache-wallpaper-thumbs.sh

menu() {
    find "$CACHE_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) -printf 'img:%p\n'
}
main() {
    choice=$(menu | wofi -c ~/.config/wofi/wallpaper -s ~/.config/wofi/style-wallpaper.css --show dmenu --prompt "Select Wallpaper:" -n)
    selected_thumb=$(echo "$choice" | sed 's/^img://')
    filename=$(basename "$selected_thumb")
    selected_wallpaper="$WALLPAPER_DIR/$filename"
    tmpWall="/tmp/awww_wallpaper.png"
    magick "$selected_wallpaper" -gravity center -crop 0x0+0+0 -resize 1920x1080^ -gravity center -crop 1920x1080+0+0 +repage "$tmpWall"
    awww img "$tmpWall" --resize no --transition-type simple --transition-fps 60 --transition-duration .5
    wal -i "$selected_wallpaper" -n
    ~/.config/hypr/scripts/wallpaper/apply-gtk-theme.sh
    pkill swayosd-server
    swayosd-server &
    swaync-client --reload-css
    cat ~/.cache/wal/colors-kitty.conf > ~/.config/kitty/current-theme.conf
    pywalfox update
    color1=$(awk 'match($0, /color2=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    color2=$(awk 'match($0, /color3=\47(.*)\47/,a) { print a[1] }' ~/.cache/wal/colors.sh)
    cava_config="$HOME/.config/cava/config"
    sed -i "s/^gradient_color_1 = .*/gradient_color_1 = '$color1'/" $cava_config
    sed -i "s/^gradient_color_2 = .*/gradient_color_2 = '$color2'/" $cava_config
    pkill -USR2 cava 2>/dev/null
    source ~/.cache/wal/colors.sh && cp -r $wallpaper ~/wallpapers/pywallpaper.jpg
    hyprctl reload
}
main
