#!/usr/bin/env bash

customFolder="${XDG_STATE_HOME:-$HOME/.local/share}/hypr-custom"
profileStateFile="$customFolder/monitor-profile"
hyprDir="${XDG_CONFIG_HOME:-$HOME/.config}/hypr"
profileDir="$hyprDir/monitors"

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

selected=$(ls "$profileDir" | sed 's/\.profile\.lua$//' | rofi -dmenu -p "Monitor profile")
[ -z "$selected" ] && exit 0

echo "$selected" > $profileStateFile
hyprctl eval "dofile('$hyprDir/monitor-profile.lua')"
notify-send "Monitor profile: $selected"
