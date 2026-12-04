#!/bin/bash
# Installs or updates Peek and the free AI it runs on (Ollama). Run it again any time to update.
set -e
tmp=$(mktemp -d)

echo "Downloading the latest Peek..."
curl -fsSL https://github.com/hackedBYmozzy/peek-share/releases/latest/download/Peek.zip -o "$tmp/Peek.zip"
pkill -x Peek || true
ditto -x -k "$tmp/Peek.zip" "$tmp"
rm -rf /Applications/Peek.app
mv "$tmp/Peek.app" /Applications/
xattr -dr com.apple.quarantine /Applications/Peek.app 2>/dev/null || true

if [ ! -d /Applications/Ollama.app ]; then
  echo "Installing Ollama (about 230 MB)..."
  curl -fSL --progress-bar https://ollama.com/download/Ollama-darwin.zip -o "$tmp/Ollama.zip"
  ditto -x -k "$tmp/Ollama.zip" /Applications
  xattr -dr com.apple.quarantine /Applications/Ollama.app 2>/dev/null || true
fi
open -g -a Ollama
for _ in $(seq 30); do curl -s localhost:11434 >/dev/null && break; sleep 1; done

# Same rule as Peek: the 7b model on 16 GB Macs, the 3b one on 8 GB.
if [ "$(sysctl -n hw.memsize)" -ge $((16 * 1024 * 1024 * 1024)) ]; then model=qwen2.5vl:7b; else model=qwen2.5vl:3b; fi
echo "Downloading the AI model $model (several GB the first time, quick after)..."
/Applications/Ollama.app/Contents/Resources/ollama pull $model

open /Applications/Peek.app
echo "Done. Press Control-Option-P to show Peek."
