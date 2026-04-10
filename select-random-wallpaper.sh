#!/bin/bash
WALLPAPER_DIRECTORY="$HOME/Pictures/Wallpapers"

PID="$(pgrep swaybg)"

SELECTED="$(find "$WALLPAPER_DIRECTORY" -type f | shuf -n 1)"

nohup swaybg -i "$SELECTED" > /dev/null 2>&1 & disown


if [[ -n $PID ]]; then
  kill $PID
fi
