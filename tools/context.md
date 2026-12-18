# tools/

Scripts for turning community slang submissions (from `/rpmaxxer export`, pasted into a GitHub
issue labelled `slang-submission`) into a reviewable lexicon PR. Not shipped with the addon itself
(not listed in `RPMaxxer.toc`) — these are maintainer-only utilities.

- `ingest.lua` — `lua5.1 tools/ingest.lua [--min N] export1.txt export2.txt ...`. Merges exported
  word/line reports, drops anything already covered by an existing `Lexicon/*.lua` rule or listed
  in `common_words.txt`, and writes `community/report.md` with the remaining candidate slang and
  flagged lines for a person to turn into actual lexicon rules.
- `propose.sh` — `tools/propose.sh <issue-number>...`. Fetches the body of each given GitHub issue
  via `gh issue view`, feeds them to `ingest.lua`, and produces the report — nothing is merged or
  committed automatically.
- `common_words.txt` — plain English words `ingest.lua` should never flag as "candidate slang"
  even if they're not in a lexicon.

These are the only place in the repo that shell out to `gh`; keep that confined to `propose.sh`
rather than spreading GitHub API calls into the addon's own Lua files.
