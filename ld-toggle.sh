#!/bin/bash

CURRENTSCHEME=$(gsettings get org.gnome.desktop.interface color-scheme);


if [[ "$CURRENTSCHEME" == "'prefer-dark'" ]]; then
    echo "then"
    gsettings set org.gnome.desktop.interface color-scheme prefer-light
else
    echo "else"
    gsettings set org.gnome.desktop.interface color-scheme prefer-dark
fi
