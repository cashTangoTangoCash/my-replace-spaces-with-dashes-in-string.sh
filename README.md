# my-replace-spaces-with-dashes-in-string.sh 🚀

A lightweight bash utility to bridge the gap between Firefox's "Save As" behavior and clean, web-friendly filenames.

## The Problem
When saving a webpage in Firefox (`Ctrl+S`), the default filename often contains spaces. If you save it this way, Firefox creates a companion folder (e.g., `Page Name_files`). If you try to rename the file later in the terminal, the internal links between the `.html` file and the folder break.

## The Solution: The "My-Replace-Spaces-With-Dashes-In-String.Sh" Workflow
This script ensures the filename is sanitized **before** you hit save.

1. **In Firefox:** Press `Ctrl+S`. The filename (sans `.html`) is already selected.
2. **Cut:** Press `Ctrl+X`.
3. **Sanitize:** Run `my-replace-spaces-with-dashes-in-string.sh` in your terminal.
4. **Paste:** Return to Firefox and press `Ctrl+V`.

The script converts spaces to dashes, removes special characters, and lowercases the string, then puts it back on your clipboard.

## Installation
1. Ensure `xclip` is installed: `sudo pacman -S xclip`
2. Make the script executable: `chmod +x my-replace-spaces-with-dashes-in-string.sh`
3. (Optional) Move to your path: `sudo cp my-replace-spaces-with-dashes-in-string.sh /usr/local/bin/`

## Usage
- **Clipboard Mode:** Just run `./my-replace-spaces-with-dashes-in-string.sh` (it will grab your `Ctrl+X` text automatically).
- **Manual Mode:** `./my-replace-spaces-with-dashes-in-string.sh My Filename With Spaces`
- **Help:** `./my-replace-spaces-with-dashes-in-string.sh --help`

## How it was Developed

This script was built through an iterative dialogue with Gemini. For a
detailed look at the logic, the alternative approaches considered, and
the evolution of the code, check the contents of the gemini-chat/
folder in this repository.
