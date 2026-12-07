# Peek

An island at the top of the Mac screen, like the iPhone's Dynamic Island. Ask it about whatever is on the screen, answered for free by AI models on OpenRouter or Google AI Studio.

- Control-Option-S shows or hides the island as a small pill. Click the pill to open the chat.
- Control-Option-P asks with nothing on screen: type blind, press Return, and the answer appears as a note at the top right. Esc or Control-Option-P again cancels. Control-Option-Space asks by voice. Control-Option-C clears the note. Control-Option-H hides everything at once.
- Peek's windows stay out of screenshots, screen recordings and screen sharing: you see it, others don't.
- Takes one silent screenshot each time you send a question, of the display under the pointer. It never watches in between.
- Voice is turned into text on the Mac and listens only until you pause.
- Click the viewfinder to drag a box around part of the screen. Questions then read only that area.
- Ask it to do something ("open a new tab", "click Next then Save", "do this 8 times") and it uses the mouse and keyboard, up to 60 steps, in your order. Move the mouse or press Control-Option-P to stop it. Needs Accessibility permission.
- Change any shortcut in ••• > Shortcuts: pick one, then press the new keys (with Control, Option or Command). Reset Shortcuts puts them back.
- Pick a logo in the ••• menu.
- Drag the handle at the bottom of the island to resize it.
- Uses OpenRouter's free models that see the screenshot itself (Gemma 4 and Nemotron VL right now), so it reads math, graphs and pictures. Free, with a limited number of questions per day. Chats stay in memory only.

Needs an Apple silicon Mac on macOS 15 or later and a free OpenRouter or Google AI Studio account.

## Install or update

Paste this in Terminal. It installs Peek and opens it. Run the same line again later to update. To open Peek normally, use Applications or Spotlight.

```bash
curl -fsSL https://raw.githubusercontent.com/hackedBYmozzy/peek-share/main/install.sh | bash
```

Then make a free key at either:

- OpenRouter: https://openrouter.ai/settings/keys (sign up, click Create Key, copy it; starts with `sk-or-`), or
- Google AI Studio: https://aistudio.google.com/apikey (click Create API key, copy it; starts with `AQ` or `AIza`). Uses Gemini Flash.

Or, with Google AI Pro, use your Gemini Pro plan instead of a key: install the Antigravity CLI, sign in, and finish its first-run setup by running this once in Terminal:

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash && ~/.local/bin/agy
```

Then quit it, open Peek's ••• menu and turn on Use Gemini Pro (Antigravity). It counts toward your Pro limits and is slower than a key, since each answer starts the CLI.

With a key: press Control-Option-S, click the pill, and paste the key as your first message. Peek saves it. On the first question, turn on Peek in System Settings > Privacy & Security > Screen & System Audio Recording, then quit Peek from its ••• menu and open it again. To let it click and type for you, also turn on Peek under Accessibility.

## Build it yourself

Needs Xcode command line tools (`xcode-select --install`). Build and install: `./build.sh`. Test: `build/Peek.app/Contents/MacOS/Peek --selftest`.

The first build makes a self-signed "Peek Local Signing" key in the login keychain, so later updates keep their permissions.
