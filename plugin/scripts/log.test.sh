#!/usr/bin/env bash
# Runs log.sh against a throwaway vault and remote.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
git init -q --bare "$t/remote"; git clone -q "$t/remote" "$t/my vault" 2>/dev/null
cd "$t/my vault"; git config user.email t@t; git config user.name t; git config push.autoSetupRemote true
mkdir templates; cp "$here/../vault/templates/daily.md" templates/
echo "VAULT=\"$t/my vault\"" > "$t/env"; export KIT_ENV="$t/env"
note=$("$here/log.sh")
"$here/log.sh" 'first \n & "quoted"' >/dev/null
"$here/log.sh" second >/dev/null
"$here/log.sh" second >/dev/null
"$here/log.sh" later "Carry over" >/dev/null
d=$(date +%F)
diff <(printf '%s\n' --- "date: $d" 'type: daily' --- "# $d" '' '## Plan' '' '## Done' '- first \n & "quoted"' '- second' '' '## Blocked' '' '## Carry over' '- [ ] later') <(sed -e :a -e '/^\n*$/{$d;N;ba' -e '}' "$note")
# A new day brings the unticked Plan and Carry over items of the last note, once, and nothing else.
rm "$note"; mkdir -p daily/2001
printf '%s\n' '## Plan' '- [ ] older' '## Carry over' > daily/2001/2001-01-01.md
printf '%s\n' '## Plan' '- [ ] planned' '- [x] finished' '## Done' '- [ ] not a task' '## Carry over' '- [ ] a & b \n' '- [ ] planned' '## Report' '- [ ] reported' > daily/2001/2001-01-02.md
"$here/log.sh" >/dev/null; "$here/log.sh" >/dev/null
diff <(printf '%s\n' '- [ ] planned' '- [ ] a & b \n') <(sed -n '/^## Carry over$/,$p' "$note" | grep '^- ')
[ "$(grep -c '^- ' "$note")" = 2 ]
if "$here/log.sh" x Nope 2>/dev/null; then echo "unknown section accepted" >&2; exit 1; fi
[ -z "$(git status --porcelain)" ] && [ "$(git rev-parse HEAD)" = "$(git --git-dir="$t/remote" rev-parse HEAD)" ]
echo ok
