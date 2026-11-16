#!/bin/bash
WALLPAPER_DIR="$HOME/backgrounds"
HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"

CHOSEN=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) \
    | xargs -I{} basename {} \
    | sort \
    | rofi -dmenu -p " Wallpaper")

[ -z "$CHOSEN" ] && exit 0

CHOSEN_PATH="$WALLPAPER_DIR/$CHOSEN"

# Save choice so it persists after reboot (hyprpaper >= 0.8 block format,
# empty monitor = every monitor)
{
    echo "splash = false"
    echo ""
    echo "wallpaper {"
    echo "    monitor ="
    echo "    path = $CHOSEN_PATH"
    echo "}"
} > "$HYPRPAPER_CONF"

# Apply immediately
if pgrep -x hyprpaper > /dev/null; then
    for MON in $(hyprctl monitors -j | jq -r '.[].name'); do
        hyprctl hyprpaper wallpaper "$MON,$CHOSEN_PATH"
    done
else
    hyprpaper & # reads the conf written above
fi

# Restart waybar (it sometimes hides after wallpaper change)
pkill waybar; sleep 0.3; waybar &
