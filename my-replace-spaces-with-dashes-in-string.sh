#!/usr/bin/bash

# Define the docstring to match your exact workflow
DOCSTRING="
DASH-IT: The Firefox Filename Sanitizer

ACTUAL WORKFLOW:
  1. In Firefox 'Save As' dialog, the filename (sans .html) is auto-selected.
  2. Press Ctrl+X to cut the name to your clipboard.
  3. Run this script in the terminal (with or without arguments).
  4. Return to Firefox and press Ctrl+V to paste the sanitized name.

USAGE:
  ./dash-it                 <- Pulls from your Ctrl+X clipboard
  ./dash-it some name       <- Uses manual arguments (quotes optional)
  ./dash-it --help          <- Shows this message
"

# 1. Handle Help Flag
if [[ "$1" == "--help" ]] || [[ "$1" == "-h" ]]; then
    echo "$DOCSTRING"
    exit 0
fi

# 2. Check for Command Line Input
if [ $# -gt 0 ]; then
    if [ $# -gt 1 ]; then
        echo "➡️  Multiple arguments detected. Merging into one string..."
    else
        echo "➡️  Using input from command line argument."
    fi
    INPUT_STR="$*"
else
    # 3. Check Clipboard (using xclip)
    INPUT_STR=$(xclip -o -selection clipboard 2>/dev/null)
    
    if [ -n "$INPUT_STR" ]; then
        echo "➡️  Clipboard detected (from your Ctrl+X). Processing..."
    else
        # 4. Prompt User if both are missing
        echo "⚠️  No argument provided and clipboard is empty!"
        read -p "Please paste the filename here and press Enter: " INPUT_STR
    fi
fi

# 5. Process the string:
# - tr ' ' '-' replaces spaces with dashes
# - sed removes characters that aren't letters, numbers, dots, or dashes
# - tr '[:upper:]' '[:lower:]' makes it lowercase for web standards
CLEANED_STR=$(echo "$INPUT_STR" | tr ' ' '-' | sed 's/[^a-zA-Z0-9._-]//g' | tr '[:upper:]' '[:lower:]')

# 6. Output Results
echo -e "\nOriginal: $INPUT_STR"
echo -e "Cleaned:  \033[1;32m$CLEANED_STR\033[0m"

# Put back on clipboard
echo -n "$CLEANED_STR" | xclip -selection clipboard

echo -e "\n✅ Success! The dashed name is on your clipboard. Return to Firefox and Ctrl+V."
