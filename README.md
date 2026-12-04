# Peek

An island at the top of the Mac screen, like the iPhone's Dynamic Island. Ask it about whatever is on the screen, answered by GPT-4.1 for free through GitHub Models.

- Control-Option-P shows or hides the island as a small pill. Click the pill to open the chat. Control-Option-Space asks by voice.
- Takes one silent screenshot each time you send a question, of the display under the pointer. It never watches in between.
- Voice is turned into text on the Mac and listens only until you pause.
- Click the viewfinder to drag a box around part of the screen. Questions then read only that area.
- Pick a logo in the ••• menu.
- Drag the handle at the bottom of the island to resize it.
- Uses GitHub Models (free with any GitHub account, limited questions per day). GPT-4.1 sees the screenshot itself, so it reads math, graphs and pictures. Chats stay in memory only.

Needs an Apple silicon Mac on macOS 15 or later and a GitHub account.

## Install or update

Paste this in Terminal. It installs Peek and opens it. Run the same line again later to update.

```bash
curl -fsSL https://raw.githubusercontent.com/hackedBYmozzy/peek-share/main/install.sh | bash
```

Then make a free token at https://github.com/settings/personal-access-tokens/new: give it a name, under Permissions > Account permissions set Models to Read-only, and click Generate token. Press Control-Option-P, click the pill, and paste the token as your first message. Peek saves it. On the first question, turn on Peek in System Settings > Privacy & Security > Screen & System Audio Recording, then quit Peek from its ••• menu and open it again.

## Build it yourself

Needs Xcode command line tools (`xcode-select --install`). Build and install: `./build.sh`. Test: `build/Peek.app/Contents/MacOS/Peek --selftest`.

The first build makes a self-signed "Peek Local Signing" key in the login keychain, so later updates keep their permissions.
