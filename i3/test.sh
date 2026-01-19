#!/usr/bin/bash

while [ true ]; do
  sleep 1
  pgrep i3lock | wc -l
done
