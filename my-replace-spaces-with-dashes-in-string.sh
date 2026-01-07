#!/usr/bin/bash

# """
# DASH-IT: The Webpage Filename Sanitizer
#
# This script converts spaces to dashes for clean, web-friendly filenames.
# This ensures Firefox saves the .html file and its associated '_files' 
# folder with matching, dash-separated names.
#
# USAGE OPTIONS:
# 1. Command Line: ./dash-it "my filename with spaces"
# 2. Clipboard:    ./dash-it (with "my filename with spaces" already copied)
#
# WORKFLOW:
# 1. In Firefox 'Save As' dialog, Ctrl+A then Ctrl+C the filename.
# 2. Run this script in your terminal.
# 3. Return to Firefox and Ctrl+V.
# """

# 1. Check for Command Line Input
if [ -n "$1" ]; then
    INPUT_STR="$1"
    echo "➡️  Using input from command line argument."
else
    # 2. Check Clipboard (using xclip)
    INPUT_STR=$(xclip -o -selection clipboard 2>/dev/null)
    
    if [ -n "$INPUT_STR" ]; then
        echo "➡️  No argument provided. Using text found on clipboard."
    else
        # 3. Prompt User
        echo "⚠️  No argument provided and clipboard is empty!"
        read -p "Please paste the filename here and press Enter: " INPUT_STR
    fi
fi

# 4. Process the string:
# - Replace spaces with dashes
# - Remove non-alphanumeric characters (excluding dots/dashes)
# - Lowercase for web standard consistency
CLEANED_STR=$(echo "$INPUT_STR" | sed 's/ /-/g' | sed 's/[^a-zA-Z0-9._-]//g' | tr '[:upper:]' '[:lower:]')

# 5. Output Results
echo -e "\nOriginal: $INPUT_STR"
echo -e "Cleaned:  \033[1;32m$CLEANED_STR\033[0m"

# Put back on clipboard
echo -n "$CLEANED_STR" | xclip -selection clipboard

echo -e "\n✅ Success! The dashed name is on your clipboard. Paste it in Firefox."
