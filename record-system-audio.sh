#!/bin/bash

RECORDINGFLAG="$HOME/recordingflag"
RECORDLOCATION="$HOME/Samples"
# Check if the recording flag is set
if [[ -f "$RECORDINGFLAG" ]]; then
  CURRENTRECORDINGPID=$(cat "$RECORDINGFLAG")
  echo $CURRENTRECORDINGPID
  kill $CURRENTRECORDINGPID
  rm $RECORDINGFLAG
#send signal to waybar to update
pkill -SIGRTMIN+8 waybar
  exit 0
fi

SOURCE="alsa_output.pci-0000_07_00.6.HiFi_Speaker_sink.monitor"
ffmpeg -f pulse -i  "$SOURCE" -ar 48000 -c:a pcm_s24le "$RECORDLOCATION/$(date +%F-%h%m%s%3N-).wav" > /dev/null 2>&1 &

PID=$!

#send signal to waybar to update
pkill -SIGRTMIN+8 waybar

echo $PID > $HOME/recordingflag
