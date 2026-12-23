---
name: init
description: Set up kit on a new PC or for a new job by interview, then verify each piece.
disable-model-invocation: true
---

# kit: init

Detect first, ask only what the machine cannot show, then prove every piece.

## 1. Detect

- `cat ~/.claude/kit.env` (a re-run: offer its values as defaults)
- `gh api user -q .login`, `git config user.name`, `git config user.email`
- the log folder (`VAULT`), default `~/Desktop/projects/worklog`. It is a private git repo, separate from this plugin.
- issue-tracker tools connected in this session (Jira, Linear, GitHub Issues, ClickUp)
- skills the playbooks call: `code-review`, `diagnosing-bugs`, `documenting`

## 2. Ask

One AskUserQuestion round, at most 4 questions, skipping anything proven above:

- **Log folder**. Exists on GitHub → clone it. None yet → step 3 creates it.
- **Work folder**: the workspace that holds the job's repos. Not there yet → its path and the git URLs; `../../scripts/workspace.sh` builds it in step 3.
- **Tracker**, and the name tickets are assigned to.
- **GitHub account**, when the detected login cannot open the log repo. Fix: `! gh auth login`.

## 3. Write and verify

1. Write `~/.claude/kit.env`, every value in double quotes:
   ```
   VAULT="<log folder>"
   WORK="<folder with the job's repos>"
   GH_USER="<github login>"
   TRACKER="<jira | linear | github | clickup>"
   TRACKER_USER="<name tickets are assigned to>"
   ```
2. No log yet → `cp -rn ../../vault/. "$VAULT"` (from this skill's base directory), `git init`, commit, then create its GitHub repo with `gh repo create <name> --private --source "$VAULT" --push`. Always private: it fills with employer and client details.
3. `~/.claude/CLAUDE.md` should tell every session to log finished tasks. Missing or pointing at an old path → show the user this line and add it on a yes: `After each finished task, run <this plugin's scripts/log.sh, absolute path> "<what changed and the outcome>"; rules in LOGGING.md beside its folder.`
4. Prove each: the file sources cleanly; `../../scripts/log.sh` (from this skill's base directory) prints today's note; the log repo is private; the tracker answers a read; `WORK` holds at least one git repo; each skill above is present, or the user accepts it missing.

Done when every line is ✅ or the user accepted the ❌. End with the checklist, then: "Next: run `/kit:start`", or for a new job, "Next: run `/kit:start onboard`".
