#!/bin/bash

# Check if the QUICKNOTE location exists
if ! [[ -v QUICKNOTE_LOCATION ]]; then 
  echo "QUICKNOTE_LOCATION not set"
  exit 1
fi

TEXT="$(fuzzel --dmenu --lines 1 --width 180  --mesg "quicknote: " -p "> " )"

if [[ -z $TEXT ]]; then
  exit 1
fi

DATE="$(date "+%Y-%m-%d")"

echo "$DATE $TEXT" >> "$QUICKNOTE_LOCATION"
