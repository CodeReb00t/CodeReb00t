#!/usr/bin/env bash
# Rewrites the rows of the table between <!-- OSS:START --> and <!-- OSS:END -->
# with my merged pull requests to repositories I don't own, newest first.
# OSS_EXCLUDE lists other owners to leave out, separated by spaces.
# The comment line and the table's header row inside the markers are kept.
set -euo pipefail

user="${OSS_USER:-CodeReb00t}"
exclude="${OSS_EXCLUDE:-AineshSridhar OperonStudio}"
readme="${1:-README.md}"
JQ="${JQ:-jq}"

grep -q '<!-- OSS:START -->' "$readme" && grep -q '<!-- OSS:END -->' "$readme" || {
  echo "OSS markers not found in $readme" >&2
  exit 1
}

rows=$(gh search prs --author "$user" --merged --limit 100 \
  --json repository,number,title,url,closedAt |
  "$JQ" -r --arg skip "$user $exclude" '
    ($skip | ascii_downcase | split(" ") | map(select(. != ""))) as $skip
    | map(select((.repository.nameWithOwner | ascii_downcase | split("/")[0]) as $o | $skip | index($o) | not))
    | sort_by(.closedAt) | reverse | .[]
    | "| [\(.repository.nameWithOwner)](https://github.com/\(.repository.nameWithOwner)) | [#\(.number)](\(.url)) \(.title | gsub("\\|"; "\\|")) | Merged |"')

# An empty result is far more likely an API hiccup than every PR vanishing.
if [ -z "$rows" ]; then
  echo "No merged PRs returned; leaving $readme as it is." >&2
  exit 0
fi

tmp=$(mktemp)
printf '%s\n' "$rows" > "$tmp.rows"
awk -v rows="$tmp.rows" '
  /<!-- OSS:START -->/ { print; inside = 1; n = 0; next }
  /<!-- OSS:END -->/   { while ((getline line < rows) > 0) print line; inside = 0; print; next }
  inside && /^\|/      { if (++n <= 2) print; next }   # header + separator only
  { print }
' "$readme" > "$tmp"
mv "$tmp" "$readme"
rm -f "$tmp.rows"
