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

## Multiple levels per voice
Most voices only expose `"light"`/`"heavy"`, but a voice can register more entries in its
`levels` array plus matching `levelNotes` (short description shown in the Settings UI dropdown -
no separate UI code needed, both are read dynamically by `Interface/Panel.lua`'s level dropdown
and `E.LevelValid` in `Loom/Loom.lua`). `Voices/Undead.lua` is the example to copy: it has 5
levels - `"light"` (locked jaw), `"heavy"` (Gutterspeak), `"apothecary"` (Royal Apothecary
Society - clinical/courteous, now with a touch of unhinged mad-scientist flavor), `"scourge"`
(a cold, passive, collective hive-mind register - "we"/"our"/"us", no sense of individuality,
mindless-thrall-under-the-Lich-King flavor), and `"lich"` (a haughty, grandiose, singular
villain-overlord register - "I"/"my"/"me", condescending toward "mortals", the opposite number
of scourge). Each extra level gets its own dedicated `xSpeech(text, ctx, kind)` function with its
own vocabulary/everyday table, greeting arrays, sentence-style handling, and opener/closer
arrays, wired into the voice's `translate` function via an `elseif level == "..."` branch.

## Known engine pitfalls to avoid when adding to any voice
- **No generic `_tails` suffix arrays appended indiscriminately** to every reply - they can
  double up with an unrelated word swap on the same line (e.g. a "trail"-themed greeting next to
  a `friend` -> `trail-mate` swap produced "trail trail-mate" - fixed in `Voices/Hunter.lua`).
  Keep every canned reply a complete, standalone line instead.
- **Sentence-style leads/tails must be complete, grammatical sentences on their own** - a
  dangling fragment like "I propose we" stacked in front of an already-complete canned reply
  reads as broken grammar. If a tail needs to follow text that might not already end in
  punctuation, insert a boundary explicitly (`if not E.EndsWithMark(s) then s = s .. "." end`)
  before appending it, rather than relying on `E.ApplySentenceStyle`'s tail mechanism to add one.
- **Keep vocabulary swaps narrow/safe** - don't blanket-replace common words that have many valid
  everyday meanings (e.g. `person`, `dead`, `kill`, `corpse`) just to chase flavor; it breaks
  ordinary sentences containing that word. Prefer flavoring greetings/canned replies/openers
  instead of mid-sentence noun/verb swaps when the word has broad legitimate use.
- **`whole = true` rules only fire when the matched phrase is a genuine clause** - bounded by
  start-of-string/punctuation on both sides with no intervening words, and the punctuation must
  immediately follow with no space (see `Loom/Loom.lua`'s `E.Apply`). A multi-word `whole` trigger
  like `"that is hard"` only matches when the player's message is literally that clause (e.g.
  "That's hard." - note `E.Uncontract` runs before a voice's own table, so write triggers in their
  *uncontracted* form), not when it's buried mid-sentence. This is also how `Voices/Flirty.lua`'s
  playful, PG-13 "innuendo" replies work (`that is hard`, `nice package`, etc.) - occasional,
  chance-gated misreadings of a whole clause, never a mid-sentence word swap, so they can't ever
  break grammar.
- **Check `E.Everyday`/explicit-rule precedence before adding `everyday.X`**: explicit rules in a
  voice's own table win ties against generated `E.Everyday` rules by array order, so adding a new
  `everyday.thanks` entry does nothing if that voice already has its own explicit `thanks` rule
  elsewhere - add new reply variety to the *existing* rule's array instead, or add an explicit
  override ahead of the generated rule in the table passed to `E.Everyday`.


1. Copy the shape of a similar existing voice file.
2. Register it in `RPMaxxer.toc`'s file list (after `Loom/Loom.lua` and the `Lexicon/*.lua` files).
3. Add it to whatever selection list surfaces it in `Interface/Panel.lua` and `Data/Settings.lua`
   (race/class/form/personality grouping) so players can actually pick it.
4. Add a few lines to `tests/samples.lua`'s corpus coverage expectations if it introduces new
   slang/jargon that should be flagged when left untranslated.
