# Logging

The single source for work-log rules. After each finished task, run `scripts/log.sh` (beside this file):

```
log.sh "ABC-123 login retry fixed, #941 merged → [[Login hardening]]"
log.sh "Ask ops for the staging key" "Carry over"
log.sh "ABC-130 waits on Sam's review" Blocked
```

It creates today's note, adds the line, commits and pushes. The part that needs judgment:

- **Line**: what changed and the outcome, with ticket keys and PR numbers, then `→ [[note]]`.
- **Linked note**: create it from `$VAULT/templates/` when missing, before running the script. Multi-day work → `work/`, a release → `releases/`, a choice the user made → `decisions/`. Set `status: done` on a note whose work just finished.

Done when the script prints the note's path.
