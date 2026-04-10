#!/bin/bash

# Check state of vpn
STATUS=$(nordvpn status | grep "Status:" | sed "s/Status: //")

if [[ "$STATUS" == "Connected" ]]; then
    nordvpn disconnect > /dev/null
    # Reconnect after 30 seconds
    (sleep 30 && nordvpn connect) &
else
    nordvpn connect
fi
