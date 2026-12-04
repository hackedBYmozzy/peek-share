# Peek

An island at the top of the Mac screen, like the iPhone's Dynamic Island. Ask it about whatever is on the screen, answered by a free AI that runs on the Mac itself (Ollama).

- Control-Option-P shows or hides the island as a small pill. Click the pill to open the chat. Control-Option-Space asks by voice.
- Takes one silent screenshot each time you send a question, of the display under the pointer. It never watches in between.
- Voice is turned into text on the Mac and listens only until you pause.
- Click the viewfinder to drag a box around part of the screen. Questions then read only that area.
- Pick a logo in the ••• menu.
- Drag the handle at the bottom of the island to resize it.
- Runs fully on the Mac with Ollama and the free Qwen2.5-VL model, which sees the screenshot itself, so it can read math, graphs and pictures. Free, no account, nothing leaves the computer. Chats stay in memory only.

Needs an Apple silicon Mac on macOS 15 or later, and about 4 GB of disk (8 GB on Macs with 16 GB of memory) for the AI model.

## Install or update

Paste this in Terminal. It installs Peek, installs Ollama if needed, downloads the AI model, and opens Peek. Run the same line again later to update.

```bash
curl -fsSL https://raw.githubusercontent.com/hackedBYmozzy/peek-share/main/install.sh | bash
```

Then press Control-Option-P. On the first question, turn on Peek in System Settings > Privacy & Security > Screen & System Audio Recording, then quit Peek from its ••• menu and open it again. Ollama must be running (it starts itself at login).

## Build it yourself

Needs Xcode command line tools (`xcode-select --install`). Build and install: `./build.sh`. Test: `build/Peek.app/Contents/MacOS/Peek --selftest`.

The first build makes a self-signed "Peek Local Signing" key in the login keychain, so later updates keep their permissions.
