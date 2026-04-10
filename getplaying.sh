#!/bin/bash
getstatus(){
CURRENTPLAY="$(mpc current)"
STATUS="$(mpc status %state%)"
case $STATUS in
  playing) ICON="" ;;
  stopped) ICON="" ;;
  paused)       ICON="" ;;
esac
echo "$ICON $CURRENTPLAY"
}

#run on scrip exec
getstatus



