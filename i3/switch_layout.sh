#!/usr/bin/bash

# Get the current layout
current_layout=$(ibus engine)

if [ "$current_layout" = "Bamboo" ]; then
  ibus engine BambooUs
else
  ibus engine Bamboo
fi
