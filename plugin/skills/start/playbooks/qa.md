# QA

Test the running app the way a user would.

1. **Pin the build.** Confirm the app under test runs the commit you mean to test, and record the commit. A stale image or a folder parked on another branch gives false results.
2. **Write the cases** from the acceptance criteria, plus the original bug, one refusal, one empty state and one permission check. Each has steps and an exact expected result.
3. **Script** them in the workspace's `qa/scripts/`, API cases first, then the browser. One browser at a time.
4. **Run**, saving a screenshot per screen case to `qa/evidence/<ticket>/`. Look at every one. A case is PASS, FAIL or NOT RUN with the reason.
5. **On a FAIL**, rule out the test and its data first, then → `bug.md`. Rerun the case and its neighbors after the fix.
6. **Clean up** the data you created.
7. **Draft** the ticket comment: build, n/n passed, one line per failure, one screenshot. **Stop** for the user's yes.
