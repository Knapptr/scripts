#!/bin/bash

NOHO=$(curl -s "wttr.in/northampton,ma?format=%t" | sed 's/\+\|F//g')
if [[ $? != 0 ]] then 
  exit 1
fi
CAMP=$(curl -s "wttr.in/georgetown,ma?format=%t" | sed 's/\+\|F//g')

if [[ $? != 0 ]] then 
  exit 1
fi

if [[ -z $NOHO  || -z $CAMP ]] then
  exit 1
fi
echo "{\"text\": \"Noho: $NOHO | Camp: $CAMP\"}"
