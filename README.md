# Horde IC Only

A World of Warcraft **Forever** (Interface 16001) addon that rewrites what you type in the normal chat bar into your Horde race's accent, and turns modern words into Azeroth terms ("in game" → "in Azeroth", "server" → "realm", "irl" → "beyond the Veil", "logging off" → "retiring to the inn", "glhf" → "good fortune and good fighting").

## Install

Copy the `HordeICOnly` folder to `World of Warcraft/<version>/Interface/AddOns/`.

## Races and levels

| Race | Levels |
|---|---|
| Orc | normal, thick |
| Troll | normal, thick |
| Tauren | normal, thick |
| Skyborne Elf | normal, thick (formal, no contractions; thick adds disdain and a little Thalassian) |
| Undead | **normal** (locked jaw), **thick** (Gutterspeak: clipped, with clicks where the tongue would be), **apothecary** (Royal Apothecary Society) |

The race is detected automatically. Gutterspeak is invented for this addon. Thalassian phrases are from memory of the lore and unverified.

## Settings

Click the bear on the minimap (right-click toggles the addon, drag to move it), or type `/hic`. The window sets race, level, channels and Azeroth terms, and has a live preview.

- **Druid forms:** the voice switches by itself (toggle with `/hic forms`). Bear form speaks in the third person as the character's first name ("Barry need heal"), caveman style: no articles, is/are or plurals, others are "cubs", "everyone" becomes "everybear", healers are "magic friend" and mana is "blue juice". Cat form has normal and thick levels. Aquatic form is a walrus. Travel form is a cat, or a chicken for Skyborne Elves.
- **Per-channel voice:** every channel can use "auto" (druid form, else your race), "always my race" (so shifting doesn't change how you sound in guild chat or whispers), or a fixed voice (e.g. always bear). Set it in the settings window or with `/hic voice <channel> <auto|race|voice>`. Guild also covers officer chat.
- **Guild chat** is off by default; turn it on with the checkbox or `/hic guild on`.

## Commands (`/hic`)

- `/hic` settings window, `/hic help`
- `/hic on|off`, `/hic status`
- `/hic race auto|orc|troll|tauren|undead|skyborne`
- `/hic level normal|thick|apothecary`
- `/hic channel <say|yell|party|raid|guild|officer|whisper|instance|emote> [on|off]`
- `/hic ic [on|off]` modern-to-Azeroth terms
- `/hic minimap` show or hide the button
- `/hic test <text>` preview in chat

Start a message with `(` or `//` to send it unchanged (out of character).

## Layout

- `Loom/` translation engine: protects links, applies rules, tidies, enforces the 255-byte limit
- `Lexicon/` Azeroth terms (`Azeroth.lua`), MMO and chat slang (`Slang.lua`), modern life (`Mundane.lua`)
- `Voices/` one file per race
- `Data/` saved settings; `Chat/` chat-box hook and `/hic`; `Interface/` settings window and minimap button

## Tests

`lua5.1 tests/run.lua`

Written from scratch. EzAccent, TrollChat and SpeakDaTroll were only inspiration for the idea; none of their code is used.
