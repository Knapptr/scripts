#!/bin/bash

TEXT="$(fuzzel --dmenu --lines 1 --minimal-lines --mesg "quicknote: " -p "> " )"

echo $TEXT
