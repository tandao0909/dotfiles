#!/usr/bin/bash

while true; do
  pactl set-source-volume alsa_input.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__hw_sofhdadsp_6__source 150%
  pactl set-source-volume NoiseTorch\ Microphone\ for\ sof-hda-dsp\ Digital\ Microphone 150%
  pactl set-source-volume NoiseTorch\ Microphone\ for\ sof-hda-dsp\ Headset\ Mono\ Microphone\ +\ Headphones\ Stereo\ Microphone 150%
  pactl set-source-volume alsa_input.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__hw_sofhdadsp__source 150%
  sleep 0.1
done
