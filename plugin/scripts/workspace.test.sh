#!/usr/bin/env bash
# Builds a throwaway workspace and checks workspace.sh and loose-ends.sh against it.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
export GIT_CONFIG_GLOBAL="$t/gitconfig"
git config --global user.email me@t; git config --global user.name me; git config --global init.defaultBranch main
git init -q --bare "$t/api.git"; git clone -q "$t/api.git" "$t/seed" 2>/dev/null
git -C "$t/seed" commit -q --allow-empty -m init; git -C "$t/seed" push -q origin main
w="$t/my work"
"$here/workspace.sh" "$w" "$t/api.git" >/dev/null
echo mine > "$w/CLAUDE.md"; echo SECRET > "$w/.env"
"$here/workspace.sh" "$w" "$t/api.git" >/dev/null
[ "$(cat "$w/CLAUDE.md")" = mine ] || { echo "rerun overwrote CLAUDE.md"; exit 1; }
[ "$(git -C "$w" ls-files -o --exclude-standard | sort | tr '\n' ' ')" = ".gitignore CLAUDE.md CONTEXT.md Makefile " ] || { echo "tracks the wrong files"; exit 1; }
git -C "$w" add -A; git -C "$w" commit -qm shared
a="$w/api"
git -C "$a" checkout -qb pushed; git -C "$a" commit -q --allow-empty -m p; git -C "$a" push -q origin pushed
git -C "$a" checkout -qb local main; git -C "$a" commit -q --allow-empty -m l
git -C "$a" checkout -qb theirs main; git -C "$a" commit -q --allow-empty --author='x <x@x>' -m r
git -C "$a" checkout -q main; git -C "$a" worktree add -q "$w/worktrees/api-1" pushed; touch "$a/f"
got=$("$here/loose-ends.sh" "$w" | sed -E 's/ +/ /g; s/, [0-9-]{10}$//')
want='no-remote . exists only on this machine
uncommitted api 1 files on main
unmerged api pushed
unpushed api local: 1 commits
worktree worktrees/api-1 clean, on pushed'
diff <(echo "$want" | sort) <(echo "$got" | sort)
echo ok
