#!/bin/bash

MODEL="$(fuzzel -d --minimal-lines  --mesg "calc:" -p "")"

ANSWER=$(echo "$MODEL" | bc)

notify-send --app-name=calc "$MODEL" "$ANSWER"


