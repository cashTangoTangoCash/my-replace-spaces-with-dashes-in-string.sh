#!/usr/bin/bash

# """
# DASH-IT: The Webpage Filename Sanitizer
#
# USAGE:
# 1. In Firefox 'Save As' dialog, highlight the filename and press Ctrl+C.
# 2. Run this script in your terminal (./dash-it.sh).
# 3. Go back to Firefox and press Ctrl+V, then Enter.
#
# NOTE: This replaces spaces with dashes and removes special characters 
# to ensure the companion '_files' folder is linked correctly.
# """

# 1. Get the input (Argument > Clipboard > Prompt)
INPUT_STR=$1

if [ -z "$INPUT_STR" ]; then
    # Try to get from clipboard (using xclip for X11)
    INPUT_STR=$(xclip -o -selection clipboard 2>/dev/null)
fi

if [ -z "$INPUT_STR" ]; then
    echo "⚠️  Clipboard is empty!"
    read -p "Please paste the filename here and press Enter: " INPUT_STR
fi

# 2. Process the string: 
# - Replace spaces with dashes
# - Remove characters that are problematic in URLs/Filenames
# - Lowercase (optional, common for web files)
CLEANED_STR=$(echo "$INPUT_STR" | sed 's/ /-/g' | sed 's/[^a-zA-Z0-9._-]//g' | tr '[:upper:]' '[:lower:]')

# 3. Output to Stdout and Clipboard
echo -e "\nOriginal: $INPUT_STR"
echo -e "Cleaned:  \033[1;32m$CLEANED_STR\033[0m"

echo -n "$CLEANED_STR" | xclip -selection clipboard

echo -e "\n✅ Success! The dashed name is now on your clipboard. Paste it in Firefox."
