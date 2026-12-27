---
name: start
description: Morning brief from the work log, or give it a task and it runs the matching playbook. Also: /kit:init, :improve, :close-day, :realign.
disable-model-invocation: true
---

# kit: start

Settings: `~/.claude/kit.env` (`VAULT`, `WORK`, `GH_USER`, `TRACKER`, `TRACKER_USER`). File or key missing → tell the user to run `/kit:init` and stop. `../../` paths are relative to this skill's base directory.

Arguments given → go to **Route**. None → **Morning brief**.

## Morning brief

1. `git -C "$VAULT" pull -q`, then read the newest note under `daily/` and every `status: open` note in `work/`, `releases/`, `decisions/`.
2. Check the live state of the tickets and PRs they name. Finished → set that note's `status: done`.
3. Run `../../scripts/log.sh` to create today's note; it brings the last note's unticked items along. Move everything in `inbox.md` into its **Plan**.
4. Brief the user: carry-over, blocked, their open PRs with age and state, open decisions, releases in flight, then one suggested first task. Done when the user picks one; route it.

## Route

1. Read `../../PRINCIPLES.md`.
2. Restate the goal and the smallest change that meets it.
3. **Start from current code.** `git fetch` every repo the task reads. Work from the default branch as it is on the remote, or the branch the user named; a folder that is behind is not evidence. Record the commit in the report.
4. **Ticket.** The task has one → assign it to the user and move it to the tracker's in-progress status. The PR links it, and it moves to done only when its acceptance criteria are met, which can be after the merge. No ticket → carry on without one.
5. Pick one row, read that playbook in full, and copy its steps into the todo list.

| Situation | Playbook |
|---|---|
| A new job, repo or codebase | `playbooks/onboard.md` |
| New or changed behavior | `playbooks/feature.md` |
| Something is broken, or a bug report came in | `playbooks/bug.md` |
| A list of bugs to sort | `playbooks/triage.md` |
| Check an area and report what is wrong | `playbooks/audit.md` |
| Test a finished change in the running app | `playbooks/qa.md` |
| The user's own PR is open: get it green, answer comments, merge it | `playbooks/land.md` |
| Other people's PRs waiting on the user, or fixes to check against a ticket | `playbooks/review.md` |
| Work to write up as tickets | `playbooks/tickets.md` |
| Ship to staging or production | `playbooks/release.md` |
| Document or PDF | the `docs` skill |
| End of the day | tell the user to run `/kit:close-day` |
| Something was missed, or after days away | tell the user to run `/kit:realign` |

No row fits → write the steps yourself, each ending in a check, show them to the user, then run them.

After each finished task, follow `../../LOGGING.md`.

## Hard rules (every playbook)

**Stop for the user's yes, every time:** merging to the default branch, deploying, deleting data, force-pushing a shared branch, and anything other people read (PR reviews, tickets, comments, messages). Show the exact text or command first. A yes covers what was shown, once. Pushing your own feature branch, opening its PR and moving the status of the user's own ticket go ahead without asking.

- **Production databases:** give the user the SQL to run; never connect.
- **Repo conventions win.** Read the repo's `CLAUDE.md`, `CONTRIBUTING`, CI files and recent merged PRs before the first edit, and match them.
- **Branch before the first edit,** from the up-to-date default branch. Use a worktree when another agent is active or the tree is dirty, and leave the user's main folder on the branch you found it on.
- **One heavy job at a time** on this machine: one test run, one build or one headless browser. Ask before running more than 4 agents at once.
- **Commit only on a clean exit.** Chain the commit behind the real exit codes of the tests and checks, never behind a search of their output.
- **Every PR shows proof:** a screenshot, a recording or real output.
- **Secrets** stay out of chat, logs, documents, commits and settings files; name where one is kept instead. One leaks → tell the user at once, and replacing it is the next task.
- **Live outside accounts** (ads, payments, email, cloud): ask before anything that can spend money or reach a customer. Label what you create as a test, remove it, and read back that it is gone.
- **Commits, PRs, reports and tickets** credit the team and name no AI, including co-author lines.
