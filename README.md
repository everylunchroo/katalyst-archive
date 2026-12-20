# Katalyst archive

These are the Roblox game scripts that Katalyst no longer supports, released as they were when support ended. Nobody maintains them. Games update all the time, so expect features to have broken. They are here for anyone who wants to read or learn from them, under the MIT licence and with no warranty of any kind.

Running scripts like these breaks Roblox's Terms of Use and can get an account banned.

[GAMES.md](GAMES.md) lists the 48 games.

## Using a script

Every file in `dist/` runs on its own. Pick the game's file, paste it into your executor and run it in that game. Nothing is downloaded from Katalyst, and nothing needs a key: every feature that used to be Premium is free.

## Layout

| Path | What it is |
| --- | --- |
| `src/games/` | One script per game, as the hub ran it. Each is `return function() return function(CTX) ... end end`. |
| `src/lib/ui.lua` | The Katalyst UI library every game draws its menu with. |
| `src/lib/adapters.lua` | Builds the older menu APIs some games still call (ZeroUI, Hypnosis, Slinky) on top of the UI library. |
| `src/premium.lua` | Stands in for the old licence module and reports every feature as unlocked. |
| `src/prelude.lua` | The short local names (`_T`, `_pc`, `_V3`...) every part expects. |
| `src/main.lua.tmpl` | The template a standalone script is built from. |
| `games.json` | Name, file and place IDs of each game. |
| `build.mjs` | Builds `dist/`. |

## Building

Edit `src/`, then rebuild with Node 18 or newer:

```
node build.mjs              # every game
node build.mjs rivals.lua   # one game
node build.mjs --check      # and compile each output with luau-compile
```

`--check` needs [`luau-compile`](https://github.com/luau-lang/luau) on your PATH, or its path in `LUAU_COMPILE`.

## What was taken out

- Licensing: the key system, saved keys, HWID checks and the Premium tab. Every feature is unlocked.
- Everything that talked to Katalyst: licence and heartbeat servers, usage logs, play counters and telemetry.
- Katalyst links: the Discord invite now points at this repository.

## What still goes out to the internet

Some scripts fetch fonts from the Google Fonts and JetBrains Mono repositories on GitHub, sounds from archive.org, and avatars and server lists from Roblox. Webhook features post only to a Discord webhook URL you type in yourself. The AI assistant features call the provider you pick (some work without a key, the rest need your own). The Strongest Battlegrounds moveset loader runs other people's public scripts from GitHub and rawscripts.net. None of those third-party scripts are part of this archive, and nobody here has reviewed them.
