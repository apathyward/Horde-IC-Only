# Voices/

One file per voice. A voice is either a **race** (Orc, Troll, Tauren, Undead, Skyborne Elf, Human,
Dwarf, Gnome, Night Elf), a **class** (Warrior, Paladin, Hunter, Rogue, Priest, Shaman, Mage,
Warlock, and DruidClass.lua for "out of form" druid), a **form** (Bear, Cat, Walrus, Chicken,
GhostWolf), or a **personality** (Flirty, Aggressive, Cutesy, Hype, Gloomy, Chaotic, Paranoid,
Warm, Cold). Every file registers itself with the shared engine in `Loom/Loom.lua`.

## Shape of a voice file
- `everyday` table: short reply idioms (`yes`, `no`, `brb`, `gg`, `heal`, `friend`/`friends`,
  `_tails` suffix phrases, etc.) consumed by `E.Everyday` for one-word/short chat triggers. Entries
  can be a plain string, an array of random choices, or (for gender-dependent wording like
  "brother"/"sister"/"sibling") a function called with no args that reads `ns.PlayerGender()`.
- `normal` / `thick` rule tables (variable names only - the two levels a voice actually reports to
  the engine are the string keys `"light"` and `"heavy"`, checked as `level == "heavy"`): ordered
  `{ from, to }` pairs compiled once via `E.Compile` and applied via `E.Apply`. "Light" is light
  flavoring; "heavy" is heavier accent/grammar rewriting (dropped helper verbs, phonetic spelling,
  etc.). Put a longer/more-specific multi-word rule *before* (so it's checked ahead of) a shorter
  rule that's a substring of it — `E.Compile` buckets by first word, so `{"the horde", ...}` and
  `{"horde", ...}` don't fight as long as the longer one is a genuine separate rule (see
  Human.lua/NightElf.lua for the "the Horde" double-article fix).
- `translate(s, level, ctx)` function: the entry point `Loom/Loom.lua` calls. Runs lexicon fixes,
  then the voice's own rule table, then any voice-specific post-processing (preface lines, case
  fixups, etc.).

## Gender conventions
- `ns.PlayerGender()` / `ns.PlayerIsFemale()` (in `Data/Settings.lua`) are for wording about the
  *speaker* — e.g. Orc's "brother"/"sister" picks, Human's "good sir"/"m'lady". Leave these as-is;
  they're unrelated to who you're talking to.
- `ctx.targetGender` (`"male"`, `"female"`, or `nil`) is who the line is being said *to* — currently
  only populated for whispers (see `Chat/Intercept.lua`), to avoid guessing wrong about someone
  you haven't actually targeted or whispered. Only use it for a voice's blanket, non-contextual
  address term for *the listener* (e.g. Dwarf's generic "lad"), not for words the player typed
  that could describe a third party. See `Voices/Dwarf.lua`'s `addressForTarget` for the pattern:
  a final word-level gsub over the fully-translated string, using `E.MatchCase` to preserve case,
  gated on `ctx.targetGender` being set so unknown targets keep today's default wording unchanged.

## Adding a new voice
1. Copy the shape of a similar existing voice file.
2. Register it in `RPMaxxer.toc`'s file list (after `Loom/Loom.lua` and the `Lexicon/*.lua` files).
3. Add it to whatever selection list surfaces it in `Interface/Panel.lua` and `Data/Settings.lua`
   (race/class/form/personality grouping) so players can actually pick it.
4. Add a few lines to `tests/samples.lua`'s corpus coverage expectations if it introduces new
   slang/jargon that should be flagged when left untranslated.
