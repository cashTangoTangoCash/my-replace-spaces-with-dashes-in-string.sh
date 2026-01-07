#!/usr/bin/bash

# For X11 users
original=$(xclip -o -sel clip)
cleaned=$(echo "$original" | sed 's/ /-/g' | tr '[:upper:]' '[:lower:]')
echo -n "$cleaned" | xclip -sel clip
