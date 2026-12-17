# Horde IC Only

A WoW **Forever** (Interface 16001) addon. Type normally in chat and it comes out in your Horde race's accent. Modern words become Azeroth words ("in game" → "in Azeroth", "server" → "realm", "logging off" → "retiring to the inn", "glhf" → "good fortune and good fighting"). Typing shortcuts are repaired first ("im" → "I'm", "dont", "cuz", "hellooo"), so each race or form says them its own way.

## Install

1. From the [latest release](https://github.com/apathyward/Horde-IC-Only/releases/latest), download **`HordeICOnly.zip`** (not the "Source code" zip).
2. Extract it into WoW Forever's `_forever_/Interface/AddOns/` folder. The zip already contains a single `HordeICOnly/` folder, so no renaming is needed.
3. Check that the manifest is at `_forever_/Interface/AddOns/HordeICOnly/HordeICOnly.toc`, then restart the game.

If you instead grab GitHub's auto-generated "Source code (zip)", you'll need to rename the extracted folder (e.g. `Horde-IC-Only-1.6.2`) to exactly `HordeICOnly` yourself — the folder name must match the `.toc` file's name for WoW to recognize it.

## Voices

- **Orc, Troll, Tauren, Skyborne Elf:** normal and thick. Each swaps words for its own (orc "okay" → "dabu", troll "luck" → "juju", tauren "tomorrow" → "when the sun rises again", skyborne "annoying" → "tiresome") and has its own grammar (orc "me" speech, troll "be", tauren "shall" and long pauses, skyborne no contractions).
- **Undead:** normal (locked jaw), thick (Gutterspeak, with clicks and clacks) and apothecary (Royal Apothecary Society).
- **Druid forms:** bear, cat, walrus (aquatic), and travel form (cat, or chicken for Skyborne Elves). Bear talks in third person using your character's name: "Barry need heal".

Your race is detected automatically. Gutterspeak is invented. The Thalassian phrases are from memory and unchecked.

## Settings

Click the bear on the minimap, or type `/hic`. Right-click the bear to turn the addon on or off.

For each channel you can turn the accent on or off and pick a voice: **Auto** (druid form, else race), **Always my race**, or a fixed voice. Guild chat is off by default. Numbered channels `/1`–`/3` are on and `/4`–`/10` (such as an OOC channel on `/6`) are off; toggle them in the settings window.

Start a message with `(` or `//` to send it as is.

You can add your own word/phrase substitutions in the settings window ("Custom words"): enter what to replace and what to replace it with, and choose where it applies — your race voice, your class voice, a form/nickname voice, only out-of-character `(...)` lines, or always. Entries are listed with a remove button and are included in `/hic export`.

## Commands

- `/hic on|off`, `/hic status`, `/hic help`
- `/hic race <auto|orc|troll|tauren|undead|skyborne|bear|cat|walrus|chicken>`
- `/hic level <normal|thick|apothecary>`
- `/hic channel <say|yell|party|raid|guild|officer|whisper|instance|emote|1-10> [on|off]`
- `/hic voice <channel> <auto|race|voice>` (channel `1`–`10` works too)
- `/hic forms [on|off]`, `/hic guild [on|off]`, `/hic ic [on|off]`
- `/hic test <text>`
- `/hic feedback [on|off]`, `/hic flag [note]`, `/hic export`, `/hic clear`

## Help improve the addon (optional, off by default)

Turn on "Help improve the addon" in settings. While on, the addon saves **word counts only** to your own saved variables: words you type, plus words in public say, yell and channel chat. It never saves sentences, player names, whispers, party, raid or guild chat.

- `/hic flag` marks your last line as a bad translation.
- `/hic export` shows a block to copy. Paste it into a "Slang submission" issue on GitHub. Nothing is sent automatically; WoW addons cannot use the network.
- `/hic clear` deletes everything saved.

Maintainers run `tools/propose.sh <issue numbers>`. It builds a report, runs the tests and opens a PR for review. Nothing merges on its own.

Check your game's addon rules before turning this on. The beta client may not load saved variables (bug 34 on ClassicWoWCommunity/forever-bugs), so settings and saved feedback can reset on relog.

## Changelog

- **1.9.1:** Custom word/phrase substitutions now always win: they're applied before the global lexicon and before a voice's own grammar, and are shielded (the same mechanism that protects item links and color codes) so a voice can no longer silently re-swap your override afterward. The sentence-type framework (question/exclamation/command/suggestion phrasing) is now wired into every remaining voice, not just Orc, Tauren and Troll — all races, all nine classic classes, and all forms (Bear, Cat, Chicken, Walrus, Ghost Wolf) react differently depending on how a line is phrased. Login now prints a one-line reminder: "Type /hic help for commands." Profiled `E.Speak`: ~0.2ms for a typical chat line and ~2.5ms worst case for a 250-character line across every voice, so there's no meaningful lag from this addon; a single dropped message is far more likely to be Blizzard's own chat flood throttle than anything in this addon, since the chat hook runs fully synchronously with no yield points.
- **1.9.0:** Golden-corpus regression test (`tests/samples.lua`, now run in CI) covers every race/class/form voice against 70 realistic chat lines and checks for empty output, bad spacing, broken `|c`/`|H` escape sequences, repeated words, and "a"/"an" mistakes. New sentence-type framework in the Loom engine (`E.SentenceType`, `E.ApplySentenceStyle`): Orc, Tauren and Troll now react differently to a question, an exclamation, a command, or a suggestion ("Let's go" -> Orc "To battle"), instead of only ever doing word-for-word swaps.
- **1.8.1:** Minimap button icon is now masked circular (it was showing as a square).
- **1.8.0:** Custom word/phrase substitutions: add your own replacements in settings, gated by category (race, class, form/nickname, out-of-character only, or always) so they apply exactly where you'd expect; listed with removal and included in `/hic export`. Race, accent level and per-channel voice pickers are now proper dropdown menus instead of click-to-cycle buttons.
- **1.6.1:** Deeper form voices. Bear drops "to" in infinitives ("need to eat" -> "need eat") and drops "will"/"shall". Cat, Walrus and Chicken get haughty/laid-back/jumpy hedging phrases. Fixed a long-standing bug: "sure" was always rewritten to "indeed", breaking "I'm not sure" into "I'm not indeed" in every voice; "not sure"/"I'm sure" are now handled correctly.
- **1.6.0:** Deeper race voices. Orc thick occasionally drops a leading subject for clipped commands ("Me need help" -> "Need help"). Troll gets patois double negatives ("don't know nuttin'"). Tauren gets more formal/subjunctive phrasing ("were I in your place"). Skyborne gets a few dramatic-fronted phrases ("scarcely can I credit"). Fixed a bug where Skyborne's "wait" swap broke sentences like "I would wait".
- **1.5.5:** Small fixes: Bear greetings and "how are you", Troll "going to the", Chicken "weary bones".
- **1.5.4:** Better flow: commas after back-soon phrases, "Barry sorry," and names or friends before "that was".
- **1.5.3:** Fewer clucks and stutters for Chicken, fewer pauses for Walrus. Fixed "no problem" (Chicken, apothecary) and "good luck" (Orc thick). Cat thick keeps the comma after "grooming".
- **1.5.2:** Fixes the repeat collapse so it catches every repeat (1.5.1 missed some). Use 1.5.2, not 1.5.1.
- **1.5.1:** Speech flow: repeated words ("pod-mate pod-mate", "orrk orrk") are collapsed; intro phrases get a comma.
- **1.5.0:** Cat, Walrus and Chicken rewritten with word swaps instead of tacked-on sounds; Walrus and Chicken gain a thick level. Bear keeps its caveman voice for thanks and sorry, and has world words (honey, cave, cubs). More swaps for all four races. Sounds are rarer, and openers like "my apologies" now get a comma.
- **1.4.0:** about 350 more race-specific word swaps (family, feelings, time, danger, food and more) for Orc, Troll, Tauren and Skyborne; "a idle" now becomes "an idle".
- **1.3.0:** Orc, Troll, Tauren and Skyborne voices rebuilt: words are swapped for race words instead of adding "dabu" or "lok'tar" to the end.
- **1.2.0:** opt-in feedback and export, `tools/` for community reports, Undead thick easier to read on long words, many translation fixes, expanded dictionaries, numbered channels.
- **1.1.0:** druid forms, per-channel voices, settings window.

## Layout

`Loom/` engine, `Lexicon/` word lists, `Voices/` one file per voice, `Data/` settings and feedback, `Chat/` chat hook and commands, `Interface/` window and minimap button, `tools/` community report scripts.

Tests: `lua5.1 tests/run.lua`

All code is original. EzAccent, TrollChat and SpeakDaTroll inspired the idea only.
