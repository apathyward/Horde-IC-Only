# Data/

Saved settings and player-facing persisted state. No WoW UI widgets live here (that's
`Interface/`); this is the data layer those UI files and `Chat/*.lua` read and write.

- `Settings.lua` — `ns.GetDB()` (per-character settings: enabled, race/level, channels, etc.) and
  `ns.GetAccountDB()` (account-wide: minimap position, feedback opt-in, custom words). Also:
  - `d.racialGloss` — off by default; when on, `Loom.lua`'s `E.GlossRacials` appends a
    plain-English parenthetical right after in-universe sayings like "Lok'tar ogar". Read by every
    `E.Speak` call site (`Chat/Intercept.lua`, `Chat/Commands.lua`, `Interface/Panel.lua`'s
    preview) as `opts.racialGloss`.
  - `ns.PlayerGender()` / `ns.PlayerIsFemale()` — the *speaker's* gender (from `UnitSex("player")`
    or a settings override), used by voices for self-referential wording ("brother"/"sister").
  - `ns.TargetGender(whisperTarget)` — the *listener's* gender, used for address terms like
    Dwarf's "lad"/"lass". Deliberately conservative: resolves from an explicit whisper target name
    via `UnitSex`, or (if not whispering) the player's current `/target` only when that unit is a
    real player (`UnitIsPlayer`) — never guesses from an NPC target, and returns `nil` (meaning
    "don't guess, keep today's default wording") otherwise. Only wired up for whispers in
    `Chat/Intercept.lua` currently; see that file's `context.md` before widening it to other
    channels.
  - Migration of the pre-1.15 `HordeICOnlyDB`/`HordeICOnlyCharDB` SavedVariables into the current
    `RPMaxxerDB`/`RPMaxxerCharDB` names — those literal global names are real on-disk artifacts
    from the old release and must stay as-is; only prose referring to the old addon name should
    be reworded elsewhere.
- `CustomWords.lua` — player-defined substitutions from the settings panel, stored in
  `RPMaxxerDB.custom`. A `category` (`race`/`class`/`nickname`/`personality`/`ooc`/`other`)
  controls *where* an entry fires; see the file's header comment for the exact matching rules.
- `Feedback.lua` — opt-in, local-only word/line feedback (`/rpmaxxer export` to copy for a GitHub
  issue). Never sends anything over the network; keep it that way.
