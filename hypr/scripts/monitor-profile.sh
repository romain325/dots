#!/usr/bin/env bash

customFolder="${XDG_STATE_HOME:-$HOME/.local/share}/hypr-custom"
profileStateFile="$customFolder/monitor-profile"
profileDir="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/monitors"

verify() {
  if [ ! -d $customFolder ]; then
    mkdir -p $customFolder 
    echo "init default custome folder"
  fi

  if [ ! -f $profileStateFile ]; then
    echo "default" > $profileStateFile 
    echo "init monitor profile at default"
  fi
}

## MAIN LOOP
verify

selected=$(cat $profileStateFile)

if [ ! "$1" = 'apply' ]; then
  selected=$(ls "$profileDir" | sed 's/\.profile\.lua$//' | rofi -dmenu -p "Monitor profile")
  [ -z "$selected" ] && exit 0
fi

hyprctl eval "dofile('$profileDir/$selected.profile.lua')"
notify-send "Monitor profile: $selected"
echo "$selected" > $profileStateFile
