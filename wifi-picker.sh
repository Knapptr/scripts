#!/bin/bash

SELECTEDNETWORK="$(nmcli connection show | grep 'wifi' | awk '{print $1}' | fuzzel --dmenu)"


