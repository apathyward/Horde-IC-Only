# Horde IC Only

A World of Warcraft **Forever** (Interface 16001) addon that rewrites what you type in the normal chat bar into your Horde race's accent, and turns modern words into Azeroth terms ("in game" → "in Azeroth", "server" → "realm", "irl" → "beyond the Veil").

## Install

Copy the `HordeICOnly` folder to `World of Warcraft/<version>/Interface/AddOns/`.

## Races and levels

| Race | Levels |
|---|---|
| Orc | normal, thick |
| Troll | normal, thick |
| Tauren | normal, thick |
| Skyborne Elf | normal, thick (formal, no contractions; thick adds disdain and a little Thalassian) |
| Undead | **normal** (locked jaw), **thick** (Gutterspeak: clicks and clacks, no tongue), **apothecary** (Royal Apothecary Society) |

The race is detected automatically. Gutterspeak's vocabulary is invented for this addon; edit `lexicon` in `Races/Undead.lua`. Thalassian phrases are from memory of the lore and unverified.

## Commands (`/hic`)

- `/hic on|off`, `/hic status`
- `/hic race auto|orc|troll|tauren|undead|skyborne`
- `/hic level normal|thick|apothecary`
- `/hic channel <say|yell|party|raid|guild|officer|whisper|instance|emote> [on|off]`
- `/hic ic [on|off]` modern-to-Azeroth terms
- `/hic test <text>` preview

Start a message with `(` or `//` to send it unchanged (out of character).

## Tests

`lua5.1 tests/test.lua`

Design inspired by EzAccent, TrollChat and SpeakDaTroll; all code here is original.
