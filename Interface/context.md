# Interface/

WoW UI widgets. **Not covered by `tests/run.lua`** — the test harness's loader explicitly skips
any file path containing `Interface\` (see `tests/run.lua`'s `.toc` parsing), since these files
use UI templates (`UIDropDownMenuTemplate`, `UICheckButtonTemplate`, etc.) that aren't mocked
there. Changes here need manual review/a real client, or a dedicated mock-based check.

- `Panel.lua` — the settings window (`/rpmaxxer` or the minimap button opens it). Left-nav + paged
  layout: a `NAV_W`-wide sidebar with clickable page buttons (General, Personality, Channels,
  Preview, Custom Words, Feedback), each page a separate child frame shown/hidden by `showPage`.
  Frame size is `FRAME_W, FRAME_H` at the top of the file — keep both in sync with the nav/page
  content if you add fields. The Personality page's label/explainer text is deliberately 2pt larger
  than the rest of the UI via `growFont(fontstring, 2)`; reuse `growFont` rather than hardcoding a
  font size if another page needs the same treatment. External API surface that other files depend
  on (`ns.RefreshPanel`, `ns.TogglePanel`, `panel.customContent`, `panel.input`) must be preserved
  if you restructure this file again — `Chat/Commands.lua` and `Interface/Minimap.lua` reference it.
- `Minimap.lua` — the draggable minimap button; left-click opens `Panel.lua`. Position/hide state
  comes from `ns.GetAccountDB().minimap`.

## Adding a settings page/control
1. Add a new page key + `newPage(f)` frame alongside the existing ones in `Panel.lua`, and a nav
   button for it in `buildNav`.
2. Keep each page's content short enough to fit `FRAME_H` — the whole point of the paged layout is
   to avoid one tall scroll of unrelated controls; add a new page rather than growing an old one.
3. If a control needs to persist, read/write it through `Data/Settings.lua`'s `ns.GetDB()` /
   `ns.GetAccountDB()`, not a new ad-hoc global.
