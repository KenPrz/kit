# Review

Read code through `gh pr diff` and fetched refs, so the user's working trees stay untouched. Tests need a checkout → use a worktree. Always pass `--repo`.

1. **Queue.** List open PRs in the repos the user works on, with their tickets. Put each in one bucket: **Review now** (requested, new commits since the user's review, or approved but unmerged), **Waiting on author**, **Stale**. Leave out the user's own. The user named PRs → skip this step.
2. **Read the intent** before any diff: ticket, parent ticket, and comments. A comment that settles a format or rule is a **contract**.
3. **Review** each PR with the `code-review` skill, then check:
   - every acceptance criterion and contract is met exactly
   - what one side sends is what the other side accepts
   - its tests pass on its branch; report skipped tests as untested
   - each CI failure: caused by this PR, or already on the default branch
   - on a re-review: each earlier finding is fixed or not, with evidence
4. **Report** a verdict per PR with what blocks it, and the merge order with its reason. Draft comments one or two sentences each, phrased as an ask, on the exact line. Confirm each line can take a comment: `gh pr diff N --repo R | python3 -I ../../../scripts/rightlines.py | grep -qx "path:line"` (path from this file's directory). Convention fixes: offer to push a cleanup commit instead. **Stop** for the user's yes.
5. **Post** what the user approved as one review. A COMMENT review leaves an earlier CHANGES_REQUESTED in force.
6. **Merge** only on the user's yes for that PR, in the repo's own merge style, with checks confirmed green first. `--auto` merges at once when branch protection requires no checks. In a stack, retarget the child PR before deleting its base branch.
7. **Update** the tickets, and draft one short message per author with ticket and PR links.
