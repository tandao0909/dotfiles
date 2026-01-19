#!/usr/bin/bash

# betterlockscreen -u PATH/TO/IMAGE

betterlockscreen -l blur

sleep 1s

while [ "$(pgrep i3lock | wc -l)" -ne 0 ]; do
  sleep 4s
  xset dpms force off
done

