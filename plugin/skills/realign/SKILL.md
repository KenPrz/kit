---
name: realign
description: Sweep the work-log vault for items that were missed — dropped carry-overs, stale open notes, unresolved blockers, unlogged work — then put each one back on today's note or close it.
disable-model-invocation: true
---

# kit: realign

The morning brief only reads the newest daily note, so anything that was not copied forward on one day disappears from every later day. Realign reads back over a window and finds what dropped out.

Settings: `~/.claude/kit.env` (`VAULT`, `WORK`, `GH_USER`); missing → run `/kit:init`.

**Window** = the 7 daily notes before today, unless the user passes a number of notes or a start date. Today's note is where items land. Read it only to see whether it already accounts for an older item; never report an item that first appears today.

## 1. Sweep

`git -C $VAULT pull -q`. The daily notes are long, so grep first and read second: pull every `- [ ]`, `- [x]`, the **Plan** and **Blocked** sections and every `[[link]]` from the window, then search the Done lines only for the ticket keys, PR numbers and subjects of the items still open. Also read `inbox.md` and every `status: open` note in `work/`, `releases/`, `decisions/`.

An item is **missed** when it was left open and nothing accounts for it. "Accounts for" means the same note or a later one ticks it, lists it under Done, or carries it again. Match on ticket key, PR number or subject, since the wording changes from day to day.

One line often bundles several tasks ("tests green; file the tickets; remove the worktree"). Judge each task on its own and report only the part still open. This applies to ticked lines too: a ticked line that ends with something still pending ("…; promotion is with ops") hides an open item.

| Check | Missed when |
|---|---|
| Carry over | An unticked `- [ ]` anywhere in a daily note (also the ones under `## Report`) that nothing accounts for |
| Plan | A Plan line with no matching Done line and no carry-over |
| Blocked | A Blocked line that nothing resolves or repeats |
| Inbox | Anything still in `inbox.md` |
| Open notes | A `status: open` note that names tickets or PRs and all of them are finished, or one that no daily note has linked for 7 days |
| Broken links | A `[[note]]` in a daily note whose note does not exist |
| Deploy steps | Migrations, seeders or artisan commands for "the next release" with no open `releases/` note holding them |
| Unlogged work | A PR the user opened, reviewed or merged in the window, or an unmerged branch with commits by the user, that no Done line mentions |

Rules for the checks:

- **Live state first.** Before listing a carry-over, check its ticket or PR, or the thing itself (does the worktree, container or file still exist?). Finished → it goes under Close, not Carry. Read tickets with the `TRACKER` tools; only a done status counts as finished (in review and ready for QA are still open). No tracker tool → say so in the report and judge from PRs alone.
- **Open notes.** Frontmatter goes stale, so also take tickets and PRs from the note body. A note that names none is judged on the 7-day rule only. A stale note with work still open is a Carry item; say what is still open.
- **Unlogged work.** Work per PR and per branch, never per commit. Scope is the repos under `$WORK` (worktrees of one repo count once); other repos are listed only when a PR was merged. Use `gh search prs --author=$GH_USER --updated=">=<start>"` and the same with `--reviewed-by=$GH_USER`, then keep the ones whose open, review or merge date falls in the window. For branches, `git log --all --author="$(git config user.name)" --since=<start>`. GitHub dates are UTC and the notes are local time, so accept a Done line one day either side. A PR that shipped inside a larger logged PR counts as logged.

Done when every open item in the window is either accounted for or on the list.

## 2. Report

Change nothing yet. Print one numbered list in this group order. The count in the first line is every numbered line. Inside a group, put first what someone else is waiting on, then newest first. Each line ends with where it was last seen and, for Carry, the evidence that it is still open.

```
Missed: 6 over 18–24 Nov

Carry
1. Tell ops the CI runner is unstable (carry over, 24 Nov)
2. ABC-301 needs a QA owner: still unassigned, To Do (report, 24 Nov)
Close
3. Checkout readiness: all 3 PRs merged 22 Nov → status: done
Create
4. [[Profile page revamp]] linked 8 times, note missing
Log
5. backend #1004 opened 24 Nov, no Done line
Drop?
6. Optional: isolate Redis keys per test worker (24 Nov, optional)

Also: 13 finished items still unticked; they get ticked on apply.
```

- **Carry**: still open; goes to today's Plan.
- **Close**: finished elsewhere; tick it or set `status: done`.
- **Create**: a note that should exist (a linked note, or a `releases/` note for loose deploy steps); made from `templates/`.
- **Log**: a Done line added to the day the work happened.
- **Drop?**: optional, parked or abandoned. Only the user decides this.

Nothing missed → say "Vault is aligned" with the window, and stop.

Then ask once: "Apply all, or which numbers to change?" the user can move an item between groups.

## 3. Apply

1. Today's note (`../../scripts/log.sh` creates it): each **Carry** item becomes a `- [ ]` line under **Plan**, ending with `(from DD Mon)`.
2. In the source notes, tick every item that was carried, closed or dropped, plus the finished-but-unticked ones from the "Also" line, so the next realign does not find them again. A line that was only partly open: tick it and leave the open part to the new Plan line. A dropped item is ticked and struck through: `- [x] ~~text~~ dropped DD Mon`.
3. **Close**, **Create** and **Log** as proposed. Remove `inbox.md` entries that were moved.
4. Add one Done line for the realign itself and push (`../../LOGGING.md` from this skill's base directory).

End with the count per group and the first Carry item as the suggested next task.
