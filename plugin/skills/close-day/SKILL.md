---
name: close-day
description: End of day — consolidate today's logs into one short report grouped by project, and set up tomorrow's carry-over.
disable-model-invocation: true
---

# kit: close-day

Settings: `~/.claude/kit.env` (`VAULT`, `WORK`, `GH_USER`); missing → run `/kit:init`. Date = today unless the user passes one.

## 1. Gather

- Today's note `$VAULT/daily/YYYY/YYYY-MM-DD.md`: **Done**, **Blocked**, **Carry over**.
- This session's finished work that has no Done line yet: add it first (`../../LOGGING.md` from this skill's base directory).
- Commits by the user today in every git repo under `$WORK` (`git log --since=midnight --author=<git user.name>` for every git repo found), and PRs the user opened, reviewed or merged today (`gh search prs --author=$GH_USER --updated=<date>`, plus `--reviewed-by=$GH_USER`). Fold anything missing from Done into it.

- `../../scripts/loose-ends.sh` (same base): work left uncommitted, unpushed or unmerged. What today touched and is still open goes to **Carry over**; report the rest as one count per kind.

Done when every commit and PR from today maps to a Done line, and every loose end from today to a carry-over.

## 2. Write the report

Group by **project**: the repo or area the work landed in (for example API, Web, Tickets, Releases, Workbench). One **action** per piece of work, titled with its ticket key when there is one. One **desc** line: the outcome, with PR numbers and status. No extra prose.

```
- API
  - ABC-123 login retry fixed
    - #941 merged, ready for QA
- Releases
  - ABC-140 login hotfix
    - Plan written, waiting on ops
```

Projects and actions sorted by weight of work, largest first. An empty project is left out.

## 3. Save and hand over

1. Add `## Report` with the report to the end of today's note. Unticked **Carry over** items stay; add any open item the report surfaced.
2. Push the vault: run `../../scripts/log.sh` with no arguments.
3. Print the report in chat, ready to paste, followed by the carry-over list as "Tomorrow:".
