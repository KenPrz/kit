#!/usr/bin/env bash
# Work log. log.sh ["line"] [Done|Plan|Blocked|"Carry over"]
# Creates today's note when missing (with the last note's unticked items), adds the line once, commits and pushes the vault.
# No line: just make sure the note exists and push. Prints the note's path.
set -euo pipefail
source "${KIT_ENV:-$HOME/.claude/kit.env}"
line=${1:-} section=${2:-Done} today=$(date +%F)
note="$VAULT/daily/${today%%-*}/$today.md"

mkdir -p "$(dirname "$note")"
if [ ! -f "$note" ]; then
  # A new note brings along what the last one left unticked under Plan and Carry over.
  last=$(find "$VAULT/daily" -name '????-??-??.md' | sort | awk -F/ -v t="$today.md" '$NF < t' | tail -1)
  cp "$VAULT/templates/daily.md" "$note"
  if [ -n "$last" ]; then
    awk '/^## / { on = ($0 == "## Plan" || $0 == "## Carry over") } on && /^- \[ \] ./ && !seen[$0]++' "$last" > "$note.open"
    sed -i "/^## Carry over\$/r $note.open" "$note"; rm "$note.open"
  fi
fi
sed -i "s/{{date:YYYY-MM-DD}}/$today/g" "$note"

if [ -n "$line" ]; then
  case $section in Plan|"Carry over") line="- [ ] $line" ;; *) line="- $line" ;; esac
  grep -qxF "## $section" "$note" || { echo "no '## $section' section in $note" >&2; exit 1; }
  tmp=$(mktemp)
  LINE=$line HEAD="## $section" awk '
    function flush() { if (inside && !seen) print ENVIRON["LINE"]; printf "%s", blanks; blanks = ""; inside = 0 }
    /^## / { flush(); if ($0 == ENVIRON["HEAD"]) { inside = 1; seen = 0 } }
    inside && $0 == ENVIRON["LINE"] { seen = 1 }
    /^[[:space:]]*$/ { blanks = blanks $0 "\n"; next }
    { printf "%s", blanks; blanks = ""; print }
    END { flush() }' "$note" > "$tmp"
  cat "$tmp" > "$note"; rm "$tmp"
fi

git -C "$VAULT" add -A
git -C "$VAULT" diff --cached --quiet || git -C "$VAULT" commit -qm "$today log"
if git -C "$VAULT" remote | grep -q .; then git -C "$VAULT" push -q; fi
echo "$note"
