#!/bin/bash
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"
RC="$HOME/.zshrc"

chmod +x "$DIR/claudebox.sh"

if grep -q "^alias claudebox=" "$RC" 2>/dev/null; then
  echo "There's already a claudebox alias in $RC, so I left it alone."
else
  ESCAPED="$(printf '%q' "$DIR/claudebox.sh")"
  printf '\nalias claudebox=%q\n' "$ESCAPED" >> "$RC"
  echo "Alias added. Open a new terminal and type claudebox."
fi