#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPEARANCE="$SCRIPT_DIR/../../theme/appearance.lua"
STATE_FILE="/tmp/hypr_transparency_toggle"

if [ -f "$STATE_FILE" ]; then
    sed -i '/active_opacity/s/= .*/= 0.88,/' "$APPEARANCE"
    sed -i '/inactive_opacity/s/= .*/= 0.8,/' "$APPEARANCE"
    rm "$STATE_FILE"
else
    sed -i '/active_opacity/s/= .*/= 1.0,/' "$APPEARANCE"
    sed -i '/inactive_opacity/s/= .*/= 1.0,/' "$APPEARANCE"
    touch "$STATE_FILE"
fi

hyprctl reload
