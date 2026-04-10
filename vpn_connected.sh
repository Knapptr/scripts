#!/bin/bash

STATUS=$(nordvpn status | grep "Status:" | sed "s/Status: //")

echo "{\"text\": \"$STATUS\"}"
