#!/usr/bin/env bash
# workspace.sh <dir> [git-url ...]
# A folder of repos cloned side by side, with the shared files around them in a local git repo of their own.
# Safe to rerun: adds what is missing, never overwrites.
set -euo pipefail
[ $# -ge 1 ] || { echo "usage: workspace.sh <dir> [git-url ...]" >&2; exit 2; }
mkdir -p "$1"; cd "$1"; shift
mkdir -p docs audits qa/scripts worktrees
new() { [ -e "$1" ] && cat >/dev/null || cat > "$1"; }

# Allowlist: a new clone, dump or .env at the root is ignored without anyone remembering to.
new .gitignore <<'F'
/*
!/.gitignore
!/CLAUDE.md
!/CONTEXT.md
!/Makefile
!/docs/
!/audits/
!/qa/
/qa/evidence/
node_modules/
.env*
.token*
F
new CLAUDE.md <<'F'
# Workspace

Separate repositories cloned side by side. This folder's own git repo tracks only the shared files; commit code inside each repository. A change across repositories uses the same branch name in each. Read a repository's own guide before changing it.

## Map

| Folder | What it is | Port | Its guide |
|---|---|---|---|

## Run it

`make up` starts everything, in order.

## How the parts talk

## Where work goes

- `worktrees/<repo>-<ticket>/`: second checkouts. Remove one when its branch merges.
- `audits/YYYY-MM-DD-<topic>.md`: findings.
- `qa/scripts/`: rerunnable checks. `qa/evidence/`: screenshots, not tracked.
- `docs/`: everything else worth keeping.

## Domain language

@CONTEXT.md
F
new CONTEXT.md <<'F'
# Domain language

Use these words in code, tickets and replies.

<!-- **Term**: what it means here, in one or two sentences.
_Avoid_: words that get confused with it -->
F
new Makefile <<'F'
.PHONY: up down
up: ## Start every service, dependencies first
	@echo "fill in: one line per service, e.g. \$$(MAKE) -C api up" && exit 1
down:
	@echo "fill in" && exit 1
F
[ -d .git ] || git init -q
for url in "$@"; do
  name=$(basename "$url" .git)
  [ -e "$name" ] || git clone -q "$url" "$name"
done
echo "$PWD"
