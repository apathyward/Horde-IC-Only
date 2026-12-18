# RPMaxxer — repo map

A WoW addon that rewrites chat text into a chosen "voice" (race/class/form/personality) before it
is sent. Load order is defined in `RPMaxxer.toc`: `Loom/Loom.lua` first (the engine), then
`Lexicon/*.lua` (word-swap rules, voice-agnostic), then `Voices/*.lua` (one file per voice), then
`Data/*.lua` (settings/custom words/feedback), then `Chat/*.lua` (hooks into the real chat boxes)
and `Interface/*.lua` (settings UI, minimap button).

Each subfolder has its own `context.md` with folder-specific detail. Start there before editing.

## Where to make common changes
- New or tweaked voice wording -> `Voices/<Name>.lua` (see `Voices/context.md`).
- A modern/slang word that should become Azeroth-flavored for every voice -> `Lexicon/*.lua` (see
  `Lexicon/context.md`), not a single voice file.
- Engine behavior shared by all voices (rule compilation, tails, gender picks, target-gender
  plumbing) -> `Loom/Loom.lua` (see `Loom/context.md`).
- Saved settings, player/target gender detection, custom words, feedback -> `Data/` (see
  `Data/context.md`).
- Slash command, minimap button, settings panel -> `Chat/` and `Interface/` (see their
  `context.md` files).
- Regression tests -> `tests/run.lua` (unit-style checks) and `tests/samples.lua` (golden-corpus
  audit); see `tests/context.md`.
- Tooling for turning community slang submissions into lexicon PRs -> `tools/` (see
  `tools/context.md`).

## Running tests
Requires `lua5.1` (`apt-get install -y lua5.1` if missing). From the repo root:
```
lua5.1 tests/run.lua        # unit-style checks, fast
lua5.1 tests/samples.lua    # golden-corpus audit across every voice/level
```
`tests/run.lua` has a handful of pre-existing flaky/failing cases unrelated to any one change
(`im -> I am (orc)`, `nightelf/normal 5 variants`, `bear no cub cub: y'all ready`,
`dwarf yes is aye`, `tidy keeps had had`) — don't be alarmed if they're still failing after an
unrelated edit; only treat *new* failures as regressions.

## Naming note
The addon was previously named "HordeICOnly" before 1.15.0 (Horde-only roleplay chat). It was
renamed to RPMaxxer and extended to cover both factions. The literal `HordeICOnly` identifiers you
may still see (SavedVariables globals in `Data/Settings.lua`, folder/file names in `README.md`'s
upgrade instructions) are intentional — they're real on-disk artifacts from the old release used
for one-time migration, not stray branding, and should not be renamed.
