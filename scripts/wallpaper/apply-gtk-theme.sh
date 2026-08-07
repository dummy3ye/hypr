#!/usr/bin/env bash
set -euo pipefail

# Apply the current pywal palette to GTK3/GTK4 via a generated gtk.css,
# then nudge the XSETTINGS daemon so already-running GTK apps reload.
# Run this AFTER `wal -i <image>` so ~/.cache/wal/gtk.css is fresh.

GTK3_DIR="$HOME/.config/gtk-3.0"
GTK4_DIR="$HOME/.config/gtk-4.0"
GTK_CSS="$HOME/.cache/wal/gtk.css"
THEME="Materia-dark-compact"
XSETTINGS_CONF="$HOME/.config/xsettingsd/xsettingsd.conf"

mkdir -p "$GTK3_DIR" "$GTK4_DIR"

if [ ! -f "$GTK_CSS" ]; then
    echo "gtk.css: missing $GTK_CSS (run wal first)" >&2
    exit 1
fi

cp "$GTK_CSS" "$GTK3_DIR/gtk.css"

# gtk-4.0/gtk.css is currently a symlink to the theme's css; replace it
# with our palette override so GTK4 layers wal colors over the theme.
rm -f "$GTK4_DIR/gtk.css"
cp "$GTK_CSS" "$GTK4_DIR/gtk.css"

# Keep the assets symlink pointing at the theme's icon assets.
[ -L "$GTK4_DIR/assets" ] || ln -sf "/usr/share/themes/$THEME/gtk-4.0/assets" "$GTK4_DIR/assets"

# Adopt the dark palette in the portals / settings daemons.
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
    gsettings set org.gnome.desktop.interface gtk-theme "$THEME"
fi

# Restart xsettingsd so it re-broadcasts Net/ThemeName etc. to running
# GTK apps (this is what makes them repaint with the new palette).
if [ -f "$XSETTINGS_CONF" ] && command -v xsettingsd >/dev/null 2>&1; then
    pkill xsettingsd 2>/dev/null || true
    xsettingsd >/dev/null 2>&1 &
fi
