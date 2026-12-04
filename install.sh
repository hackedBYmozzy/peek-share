#!/bin/bash
# Installs or updates Peek. Run it again any time to update.
set -e
tmp=$(mktemp -d)
echo "Downloading the latest Peek..."
curl -fsSL https://github.com/hackedBYmozzy/peek-share/releases/latest/download/Peek.zip -o "$tmp/Peek.zip"
pkill -x Peek || true
ditto -x -k "$tmp/Peek.zip" "$tmp"
rm -rf /Applications/Peek.app
mv "$tmp/Peek.app" /Applications/
xattr -dr com.apple.quarantine /Applications/Peek.app 2>/dev/null || true
open /Applications/Peek.app
echo "Done. Press Control-Option-P to show Peek."
