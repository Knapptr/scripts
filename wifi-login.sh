#!/bin/bash
#scan
nmcli device wifi rescan

#get network name
NETWORK="$(nmcli -f SSID,Security -t device wifi list | awk -F ":" '$1 != "" && $2 != "" {print $1}' | fuzzel --dmenu --mesg 'Wifi SSID')"

#Add handling for if no network selected TODO
if [[ "$NETWORK" == "" ]];then
  exit 1
fi

echo $NETWORK
# check if list of known connections 
if nmcli -t -f NAME connection show | grep -qx "$NETWORK" ; then
  # Its a known network, just connect
  echo "known network"
  nmcli con up $NETWORK
  notify-send "Connected to: $NETWORK"
else 
  # not a know network, get a password
  PASSWORD="$(fuzzel --dmenu --password --mesg 'Password' -l 1)"

  if nmcli device wifi connect "$NETWORK" password "$PASSWORD"; then
    notify-send "Connected to: $NETWORK"
    echo 'cennected'
  else
    notify-send "Could not connect to $NETWORK"
    echo 'not connected'
  fi
fi



# Login
# nmcli device wifi connect NETWORKNAME password PASSWORD

# # Look at connections
# nmcli connections

# # nmcli scan
# nmcli device wifi rescan

# # nmcli list networks
# nmcli device wifi list
