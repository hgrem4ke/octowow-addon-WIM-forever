<!-- export-addons-octowow -->
# WIM — OctoWoW Forever

WIM (WoW Instant Messenger) shows whispers in their own windows, like an instant messenger.

Target client: OctoWoW Forever (interface 16001).

## How it works

- Each conversation opens in its own window; windows can be grouped in **tabs**. Other chat types can have windows too.
- A **history** of conversations is saved and can be browsed.
- Text can be copied (raw or BBCode), web addresses are clickable, and there are emoticons, skins and custom sounds.
- Window behaviour (pop-up rules, combat behaviour, animations) is highly configurable, and an exposé function moves windows out of the way.
- A minimap button gives access to conversations and options.

On OctoWoW Forever the client leaves a trailing space or dash on player names in whisper events; this version removes it.

## Commands

`/wim` opens the options. Sub-commands include `help`, `enable`, `toggle`, `clear`, `rl` (reload) and, for troubleshooting, `debug`.

## Installation

1. On GitHub, use **Code → Download ZIP** and unzip it.
2. Copy `WIM` into `_forever_\Interface\AddOns` inside your game folder.
3. Restart the game completely (a `/reload` is not enough for new files).

## Credits

Pazza (John Langone), updated by Sylvanaar, MysticalOS and Humfras — base [wow-instant-messenger](https://github.com/Legacy-of-Sylvanaar/wow-instant-messenger) 3.20.3, version 3.20.3-octo1.

## Licence

All Rights Reserved (see `WIM/LICENSE`).

See [CHANGELOG.md](CHANGELOG.md) for the history of this repository.
