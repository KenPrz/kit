# Release

1. **Read the deploy workflow files** on the default branch. Describe the process from them, never from the last release's notes.
2. **List** what ships: PRs, tickets, versions, and the current production versions as the rollback.
3. **Find what the pipeline won't do:** seeders, one-off commands, config, permissions.
4. **Write read-only preflight SQL** for every migration that touches existing rows. A recent production dump exists → rehearse on it; otherwise say it was not rehearsed.
5. **Write the plan** in a `releases/` note: order, manual steps, preflight, rollback, who to warn. Someone else runs the deploy → draft their ticket too.
6. **Stop** for the user's yes.
7. **Verify after the deploy:** the running version, one real user path, and the error log. Record the result in the note.

**Hotfix:** branch from what production runs, `cherry-pick -x` the merged fix, and open the PR into the production branch.
