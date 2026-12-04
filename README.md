# Peek

An island at the top of the Mac screen, like the iPhone's Dynamic Island. Ask it about whatever is on the screen, answered for free by AI models on OpenRouter.

- Control-Option-P shows or hides the island as a small pill. Click the pill to open the chat. Control-Option-Space asks by voice.
- Takes one silent screenshot each time you send a question, of the display under the pointer. It never watches in between.
- Voice is turned into text on the Mac and listens only until you pause.
- Click the viewfinder to drag a box around part of the screen. Questions then read only that area.
- Pick a logo in the ••• menu.
- Drag the handle at the bottom of the island to resize it.
- Uses OpenRouter's free models that see the screenshot itself (Gemma 4 and Nemotron VL right now), so it reads math, graphs and pictures. Free, with a limited number of questions per day. Chats stay in memory only.

Needs an Apple silicon Mac on macOS 15 or later and a free OpenRouter account.

## Install or update

Paste this in Terminal. It installs Peek and opens it. Run the same line again later to update. To open Peek normally, use Applications or Spotlight.

```bash
curl -fsSL https://raw.githubusercontent.com/hackedBYmozzy/peek-share/main/install.sh | bash
```

Then make a free key at https://openrouter.ai/settings/keys (sign up, click Create Key, copy it). Press Control-Option-P, click the pill, and paste the key as your first message. Peek saves it. On the first question, turn on Peek in System Settings > Privacy & Security > Screen & System Audio Recording, then quit Peek from its ••• menu and open it again.

## Build it yourself

Needs Xcode command line tools (`xcode-select --install`). Build and install: `./build.sh`. Test: `build/Peek.app/Contents/MacOS/Peek --selftest`.

The first build makes a self-signed "Peek Local Signing" key in the login keychain, so later updates keep their permissions.
