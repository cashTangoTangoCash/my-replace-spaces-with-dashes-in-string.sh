#!/usr/bin/bash

# Define the docstring as a variable to keep the code clean
DOCSTRING="
DASH-IT: The Webpage Filename Sanitizer

This script converts spaces to dashes for clean, web-friendly filenames.

USAGE OPTIONS:
  1. Command Line: ./dash-it my filename with spaces
  2. Clipboard:    ./dash-it (with text already copied)
  3. Help:         ./dash-it --help

WORKFLOW:
  1. In Firefox 'Save As' dialog, Ctrl+A then Ctrl+C the filename.
  2. Run this script in your terminal.
  3. Return to Firefox and Ctrl+V.
"

# 1. Handle Help Flag
if [[ "$1" == "--help" ]] || [[ "$1" == "-h" ]]; then
    echo "$DOCSTRING"
    exit 0
fi

# 2. Check for Command Line Input
if [ $# -gt 0 ]; then
    if [ $# -gt 1 ]; then
        echo "➡️  Multiple arguments detected. Merging them into one string."
    else
        echo "➡️  Using input from command line argument."
    fi
    INPUT_STR="$*"
else
    # 3. Check Clipboard (using xclip)
    INPUT_STR=$(xclip -o -selection clipboard 2>/dev/null)
    
    if [ -n "$INPUT_STR" ]; then
        echo "➡️  No argument provided. Using text found on clipboard."
    else
        # 4. Prompt User
        echo "⚠️  No argument provided and clipboard is empty!"
        read -p "Please paste the filename here and press Enter: " INPUT_STR
    fi
fi

# 5. Process the string
CLEANED_STR=$(echo "$INPUT_STR" | tr ' ' '-' | sed 's/[^a-zA-Z0-9._-]//g' | tr '[:upper:]' '[:lower:]')

# 6. Output Results
echo -e "\nOriginal: $INPUT_STR"
echo -e "Cleaned:  \033[1;32m$CLEANED_STR\033[0m"

# Put back on clipboard
echo -n "$CLEANED_STR" | xclip -selection clipboard

echo -e "\n✅ Success! The dashed name is on your clipboard. Paste it in Firefox."
