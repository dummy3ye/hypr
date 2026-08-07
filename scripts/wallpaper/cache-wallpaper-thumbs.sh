#!/bin/bash
WALLPAPER_DIR="$HOME/wallpapers/walls"
CACHE_DIR="$HOME/.cache/wallpaper-thumbs"
THUMB_SIZE=300

mkdir -p "$CACHE_DIR"

find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) | while read -r img; do
    filename=$(basename "$img")
    cached="$CACHE_DIR/$filename"
    if [ ! -f "$cached" ] || [ "$img" -nt "$cached" ]; then
        magick "$img" -resize "${THUMB_SIZE}x${THUMB_SIZE}" "$cached"
    fi
done

find "$CACHE_DIR" -type f | while read -r cached; do
    filename=$(basename "$cached")
    original="$WALLPAPER_DIR/$filename"
    if [ ! -f "$original" ]; then
        rm "$cached"
    fi
done
