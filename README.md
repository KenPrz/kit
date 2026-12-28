# kit

kit is a Claude Code plugin with a memory. It has two parts, in two separate places:

- **The plugin** (this repo). It picks the right steps for a task and checks the result.
- **Your work log** (your own private repo). One note per day, in plain Markdown. The plugin reads it in the morning and writes to it all day.

New here? Do [Set up a PC](#set-up-a-pc), then read [A normal day](#a-normal-day). Together they take about 15 minutes.

## Why it exists

An AI agent forgets everything between sessions. It also tends to say "done" before it checks. kit fixes both:

| Problem | What kit does |
|---|---|
| Yesterday's work is forgotten | The morning brief reads the log and the live tickets |
| The agent guesses at a fix | The bug playbook makes it reproduce the bug first |
| "Done" means "it compiles" | Each playbook ends with proof from the running app |
| The agent posts or merges too early | The hard rules stop it until you say yes |
| Work stays on one laptop | `loose-ends.sh` lists every branch that is not pushed |

## How it works

```mermaid
flowchart LR
  You -->|/kit:start fix the login bug| Router
  Router -->|picks one| Playbook
  Playbook --> Work[Work, one checked step at a time]
  Work -->|merge, deploy or post| Yes{Your yes}
  Work --> Log[Line in today's note]
  Yes --> Log
  Log -->|next morning| Brief[Morning brief]
  Brief --> You
```

1. You type `/kit:start` and the task.
2. The router reads the ten [principles](plugin/PRINCIPLES.md) and restates your goal.
3. It picks one playbook and copies the steps into its todo list.
4. It works through the steps. Reversible work goes ahead without questions.
5. It stops for your yes before anything that is hard to undo or that other people read.
6. It adds one line to today's note and pushes the log.

## A normal day

| When | Type | You get |
|---|---|---|
| Morning | `/kit:brief` | What is open, what is blocked, and one suggested first task |
| Each task | `/kit:start <the task>` | The task, done with the matching playbook |
| End of day | `/kit:close-day` | A short report to paste, and tomorrow's list |
| After days away | `/kit:realign` | Items that fell out of the log in the last 7 notes |

You do not name a playbook. Say what you need:

```
/kit:start the export button does nothing on Safari
/kit:start review the open PRs
/kit:start here are 30 bugs from QA, tell me which are still real
```

## Commands

| Command | Does |
|---|---|
| `/kit:brief` | Gives the morning brief and suggests a first task |
| `/kit:start <task>` | Runs a task with the matching playbook |
| `/kit:close-day` | Groups today's work by project and finds loose ends |
| `/kit:realign` | Finds missed items and puts them back on today |
| `/kit:explain <topic>` | Asks how well you know a topic, then explains it at that level |
| `/kit:improve` | Changes kit. Say what to change, or let it look for friction in the log. |
| `/kit:init` | Sets up a PC or a new job, then tests each part |

`docs` has no command to remember. Ask for a document or a PDF, and you get a formal memorandum.

## Playbooks

| Playbook | Use it for | It ends with |
|---|---|---|
| [onboard](plugin/skills/start/playbooks/onboard.md) | A new job, repo or codebase | An app that runs and a guide that works |
| [feature](plugin/skills/start/playbooks/feature.md) | New or changed behavior | A PR with proof |
| [bug](plugin/skills/start/playbooks/bug.md) | One broken thing | The root cause, and a test that failed before the fix |
| [triage](plugin/skills/start/playbooks/triage.md) | A list of bugs | Each bug in one state, with an owner |
| [audit](plugin/skills/start/playbooks/audit.md) | "What is wrong with this area?" | Ranked findings with evidence. No code changes. |
| [qa](plugin/skills/start/playbooks/qa.md) | A finished change | Pass or fail per case, with screenshots |
| [land](plugin/skills/start/playbooks/land.md) | Your own open PR | A merged PR, or the name of what it waits for |
| [review](plugin/skills/start/playbooks/review.md) | Other people's PRs | A verdict per PR and draft comments |
| [tickets](plugin/skills/start/playbooks/tickets.md) | Work to write up | Tickets in order, with owners |
| [release](plugin/skills/start/playbooks/release.md) | Staging or production | A plan with a rollback, then a check of the live system |

If no playbook fits, the router writes the steps and shows them to you first.

## What it never does without your yes

- Merge to the default branch
- Deploy
- Delete data
- Force-push a shared branch
- Post anything that other people read: reviews, tickets, comments, messages

One yes covers one action. kit pushes your own feature branch and opens its PR without asking. It never connects to a production database; it gives you the SQL.

The full list is under **Hard rules** in [the router](plugin/skills/start/SKILL.md). These rules are instructions, not a lock. Keep branch protection on in the repos that matter.

## Set up a PC

You need `git`, `gh` (logged in) and Claude Code. Obsidian is optional.

1. Install the plugin:
   ```bash
   claude plugin marketplace add KenPrz/kit
   claude plugin install kit@kit
   ```
2. Start Claude Code and run `/kit:init`. It asks up to four questions, creates your private log or clones the one you have, then tests each part.
3. In Obsidian, open the log folder as a vault and turn on the Dataview plugin.

To change the plugin, clone this repo and add the folder in step 1 in place of `KenPrz/kit`.

`/kit:init` writes your settings to `~/.claude/kit.env`:

| Setting | Meaning |
|---|---|
| `VAULT` | The folder of your work log |
| `WORK` | The folder that holds your job's repos |
| `GH_USER` | Your GitHub login |
| `TRACKER` | `jira`, `linear`, `github` or `clickup` |
| `TRACKER_USER` | The name your tickets are assigned to |

The playbooks also use three skills that are not in this repo: `code-review`, `diagnosing-bugs` and `documenting`. `/kit:init` tells you which are missing.

## Start a new job

> Start a new log for a new job. The old one holds notes about your last employer, and a clone copies them to the new PC.

1. Run `/kit:init`. Give it a new log folder and the new work folder.
2. Run `/kit:start onboard` with the git addresses of the repos.

It builds a workspace: separate repos side by side, with shared files around them.

```
work/
├── CLAUDE.md      map of the repos, ports, how the parts talk
├── CONTEXT.md     the words the team uses, and what they mean
├── Makefile       "make up" starts everything
├── api/  web/     your repos, each with its own git history
├── worktrees/     second checkouts: <repo>-<ticket>
├── audits/        findings, by date
├── qa/scripts/    checks you can run again
└── docs/
```

The shared files get their own git repo, on your PC only. It ignores everything else, so the clones, data dumps and `.env` files stay out of it.

## The log

Keep this repo private. It fills with names, clients and details of production systems.

| Folder | Holds |
|---|---|
| `daily/` | One note per day: Plan, Done, Blocked, Carry over |
| `work/` | Work that takes more than one day |
| `releases/` | One note per release |
| `decisions/` | Choices, open or settled |
| `people/` | Teammates |
| `templates/` | The start of each kind of note |
| `inbox.md` | Loose thoughts. The morning brief sorts them. |

`Home.md` shows the open items in Obsidian. An unticked **Plan** or **Carry over** line moves to the next day's note by itself. The rules for a good line are in [LOGGING.md](plugin/LOGGING.md).

## Scripts

Run these from a clone of this repo. They work without Claude.

| Script | Does |
|---|---|
| `plugin/scripts/log.sh "text" [section]` | Adds a line to today's note, commits and pushes. The section is `Done` if you leave it out. |
| `plugin/scripts/loose-ends.sh [folder]` | Lists work that is uncommitted, unpushed or unmerged. Changes nothing. |
| `plugin/scripts/workspace.sh <folder> [git-url ...]` | Builds the workspace above. Safe to run again. |
| `plugin/scripts/rightlines.py` | Lists the lines of a PR diff that can take a comment |

`log.sh` commits everything in the log repo that has changed, not only the note.

## Change kit

1. Run `/kit:improve` and say what to change. It shows you the new text before it edits.
2. Load the change with `/plugin marketplace update kit`.

If you edit a script by hand, run the tests:

```bash
plugin/scripts/log.test.sh && plugin/scripts/workspace.test.sh
```

## When something is wrong

| You see | Do this |
|---|---|
| It tells you to run `/kit:init` | Run it. The settings file or one setting is missing. |
| An edit has no effect | Run `/plugin marketplace update kit`, then start a new session. If it still has no effect, raise `version` in `plugin/.claude-plugin/plugin.json`. |
| `log.sh` fails at the push | The line is saved and committed on this PC. In the log folder, run `git pull --rebase`, then `git push`. |
| `loose-ends.sh` lists a merged branch as `unmerged` | The PR was squash-merged. Check the PR, then delete the branch. |
| The wrong playbook runs | Name the one you want: `/kit:start audit the billing page` |

## Credits

The principles are adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (MIT). The figure rules and the layout checker in `docs` come from [diagram-design](https://github.com/cathrynlavery/diagram-design) by Cathryn Lavery (MIT). kit is under the [MIT license](LICENSE).
