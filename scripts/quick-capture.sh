#!/bin/zsh
# Quick Capture → Second Brain inbox
# Drops a brain dump into the vault's inbox/ as a timestamped markdown note.
#
# Usage:
#   echo "some text" | quick-capture.sh      # text from stdin (how Shortcuts calls it)
#   quick-capture.sh --dialog                # pops a native text box itself (for dictation tools)
#
# Prints the path of the note it created (empty input = no-op).

# ── EDIT THIS: absolute path to your vault's inbox folder ──
INBOX="$HOME/path/to/your-vault/inbox"

mkdir -p "$INBOX"

text=""
if [[ "$1" == "--dialog" ]]; then
  text=$(osascript -e 'text returned of (display dialog "Brain dump:" default answer "" with title "Quick Capture → Second Brain" buttons {"Cancel", "Save"} default button "Save")' 2>/dev/null) || exit 0
else
  text=$(cat)
fi

# Bail on empty / whitespace-only input
if [[ -z "${text//[[:space:]]/}" ]]; then
  exit 0
fi

file="$INBOX/$(date +%Y-%m-%d_%H%M%S).md"
print -r -- "$text" > "$file"
echo "$file"
