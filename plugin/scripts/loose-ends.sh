#!/usr/bin/env bash
# loose-ends.sh [dir]   Read-only. Lists unfinished work in every git repo under dir (default: $WORK).
# As of the last fetch. A squash-merged branch still shows as "unmerged": check its PR before acting.
set -euo pipefail
if [ $# -ge 1 ]; then root=$1; else source "${KIT_ENV:-$HOME/.claude/kit.env}"; root=$WORK; fi
root=$(realpath "$root"); seen=" "
row() { printf '%-12s %-40s %s\n' "$1" "$2" "$3"; }

while IFS= read -r dotgit; do
  dir=${dotgit%/.git}; name=${dir#"$root"}; name=${name#/}; name=${name:-.}
  common=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || { row broken "$name" "git cannot read it"; continue; }
  dirty=$(git -C "$dir" status --porcelain | wc -l)
  if [ "$dirty" -gt 0 ]; then row uncommitted "$name" "$dirty files on $(git -C "$dir" branch --show-current)"
  elif [ -f "$dotgit" ]; then row worktree "$name" "clean, on $(git -C "$dir" branch --show-current)"; fi

  case $seen in *" $common "*) continue ;; esac   # branches and stashes are shared by a repo's worktrees
  seen="$seen$common "
  stashes=$(git -C "$dir" stash list | wc -l); [ "$stashes" -eq 0 ] || row stash "$name" "$stashes"
  git -C "$dir" remote | grep -q . || { row no-remote "$name" "exists only on this machine"; continue; }
  me=$(git -C "$dir" config user.email || true)
  base=$(git -C "$dir" rev-parse --abbrev-ref origin/HEAD 2>/dev/null) || base=origin/main
  while IFS='|' read -r branch email when; do
    [ "$email" = "<$me>" ] || continue           # skip refs fetched to review someone else's PR
    n=$(git -C "$dir" rev-list --count "$branch" --not --remotes)
    if [ "$n" -gt 0 ]; then row unpushed "$name" "$branch: $n commits, $when"
    elif git -C "$dir" rev-parse -q --verify "$base" >/dev/null && ! git -C "$dir" merge-base --is-ancestor "$branch" "$base"; then
      row unmerged "$name" "$branch, $when"; fi
  done < <(git -C "$dir" for-each-ref refs/heads --format='%(refname:short)|%(authoremail)|%(committerdate:short)')
done < <(find "$root" \( -name node_modules -o -name vendor \) -prune -o -name .git -print -prune | sort) | sort
