---
name: improve
description: Change the kit plugin. Say what to change, or say nothing and it finds friction in recent logs.
disable-model-invocation: true
---

# kit: improve

Settings: `~/.claude/kit.env` (`VAULT`, the log). The plugin source is the folder that `claude plugin marketplace list` shows for `kit`; installed straight from GitHub → clone or fork it first and add that folder as the marketplace. Read the files a change touches, and `PRINCIPLES.md`, before proposing it.

## 1. Find the change

**The user said what to change** → that is the change. Ask only what it leaves open.

**Nothing given** → read the last 10 daily notes, the open notes, and this session. Look for friction: an item carried over 3+ days, a step done by hand, a correction given twice, work with no playbook, a rule nobody follows. Rank at most 5, each with its dated evidence and the smallest change that removes it. Ask which to adopt (one AskUserQuestion, multiSelect).

Prefer, in order: delete a line, sharpen a line, turn it into a script, add a line.

## 2. Apply

1. Show before → after, and get a yes on the exact text.
2. Edit. A log layout change updates `plugin/vault/` and the same files in `$VAULT`. A script change runs `scripts/*.test.sh`.
3. Bump `version` in `.claude-plugin/plugin.json`.
4. The plugin may be public: nothing from the log, an employer or a client goes into it. Commit it.
5. Log it (`LOGGING.md`), with a `decisions/` note when a rule changed.

End with: "Next: run `/plugin marketplace update kit`."
