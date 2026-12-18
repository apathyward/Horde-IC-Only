# Chat/

Hooks the addon into the real chat UI and slash commands.

- `Intercept.lua` — hooks the chat edit box's send path. `ns.ProcessInput(raw, chatType,
  channelNum, whisperTarget)` runs the typed text through `E.Speak` using the active voice/level
  for the given channel. `whisperTarget` is threaded through so `E.Speak` can compute
  `ctx.targetGender` (see `Data/context.md`'s `ns.TargetGender`) — it comes from either a parsed
  `/w PlayerName message` slash command or the whisper chat box's `tellTarget` attribute (distinct
  from `channelTarget`, which is for numbered `/1`-`/10` channels). Target-gender detection is only
  computed for `ctype == "WHISPER"` today — intentionally not applied to SAY/YELL/etc. so the
  addon never guesses a stranger's or an NPC's sex from an ambient `/target`.
- `Commands.lua` — the `/rpmaxxer` slash command (status line, on/off toggles, opens the settings
  panel).

## Extending target-gender detection to other channels
If asked to widen this beyond whispers, reuse `ns.TargetGender()` (it already falls back to the
player's current `/target`, gated on `UnitIsPlayer`) — just compute and pass `targetGender` for
the additional `ctype` values in `Intercept.lua`'s `rewrite()`/send-hook, the same way it's done
for `WHISPER`. Don't duplicate the gender-resolution logic itself; it belongs in
`Data/Settings.lua`.
