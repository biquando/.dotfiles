#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Start kitty
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🐈


open -n -a kitty --args --single-instance -d "$HOME" \
  -o remember_window_size=no \
  -o initial_window_width=100c \
  -o initial_window_height=30c \
  >/dev/null 2>&1
