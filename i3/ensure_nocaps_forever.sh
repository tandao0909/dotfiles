#!/usr/bin/bash

# Check if Caps Lock is on and turn it off
if xset -q | grep -q "Caps Lock:   on"; then
  xdotool key Caps_Lock
fi
# Ensure the ctrl:nocaps option is set
setxkbmap -option ctrl:nocaps
