#!/usr/bin/env bash
# Turn community submissions (GitHub issues labelled "slang-submission") into a review PR.
# Usage: tools/propose.sh <issue-number>...   Needs gh and lua5.1. Nothing is merged automatically.
set -euo pipefail
[ $# -ge 1 ] || { echo "usage: tools/propose.sh <issue-number>..."; exit 1; }
cd "$(dirname "$0")/.."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
files=()
for n in "$@"; do
  gh issue view "$n" --json body --jq .body > "$tmp/$n.txt"
  files+=("$tmp/$n.txt")
done

lua5.1 tools/ingest.lua "${files[@]}"
lua5.1 tests/run.lua

branch="community/report-$(date +%Y%m%d-%H%M%S)"
git checkout -b "$branch"
git add community/report.md
git commit -m "Add community report from issues: $*"
git push -u origin "$branch"
refs=$(printf 'Refs #%s\n' "$@")
gh pr create --title "Community slang report" --body "Candidate words and flagged translations from player exports. Review, then add lexicon rules and fixes in this PR.

$refs"
