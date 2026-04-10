#!/bin/bash

DIRECTORY="$HOME/Pictures/Wallpapers"


SELECTED="$( ( find $DIRECTORY -type f -printf "%f\n"; echo "RANDOM"; ) | fuzzel -d)"

#exit if nothing selected
if [[ -z $SELECTED ]];then
  exit 0
fi

PID="$(pgrep swaybg)"
if [[ $SELECTED == RANDOM ]]; then
  $HOME/scripts/select-random-wallpaper.sh
else


nohup swaybg -m fill -i "$DIRECTORY/$SELECTED" >  /dev/null 2>&1 & disown

fi


if [[ -n $PID ]]; then
  kill $PID
fi

echo "$SELECTED"
