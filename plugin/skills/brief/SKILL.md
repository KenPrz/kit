---
name: brief
description: Morning brief from the work log (what is open, what is blocked) and one suggested first task.
disable-model-invocation: true
---

# kit: brief

Settings: `~/.claude/kit.env` (`VAULT`, `WORK`, `GH_USER`, `TRACKER`, `TRACKER_USER`). File or key missing → tell the user to run `/kit:init` and stop. `../../` paths are relative to this skill's base directory.

1. `git -C "$VAULT" pull -q`, then read the newest note under `daily/` and every `status: open` note in `work/`, `releases/`, `decisions/`.
2. Check the live state of the tickets and PRs they name. Finished → set that note's `status: done`.
3. Run `../../scripts/log.sh` to create today's note; it brings the last note's unticked items along. Move everything in `inbox.md` into its **Plan**.
4. Brief the user: carry-over, blocked, their open PRs with age and state, open decisions, releases in flight, then one suggested first task. Done when the user picks one; read `../start/SKILL.md` and follow it from **Route**, with that task.
