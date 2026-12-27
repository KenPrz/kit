# Feature

1. **Trace** the code the change touches and find what already does part of it. Done when you can name every caller affected.
2. **Shape** the data first: types, states, the API contract. More than one reasonable shape → build a quick prototype of each and compare.
3. **Split** into units that each land and verify alone. Large enough to need tickets → `tickets.md`.
4. **Build** one unit at a time with its test. Run the affected tests and their neighbors before the next unit.
5. **Existing rows.** Schema or rule change → answer "what happens to data already in production?" with a migration that is safe to run twice.
6. **Prove it** on the running app, on the branch under test; user-facing changes follow `qa.md`. Then apply **Tests that can fail**, checking for these false passes:
   - the fixture is empty, so nothing was exercised: assert the precondition first
   - a fallback hides missing wiring: assert the exact number
   - a neighboring test pins the old behavior: search all tests for the rule you changed
7. **Docs.** Fix every sentence the change made false.
8. **Open the PR** with Why, What changed, Blast radius, Verification (real output), and deploy steps when there are any. Run `code-review` on the branch first. Hand back without waiting for CI, and log `Land #N` under **Carry over** so the PR is not forgotten. `land.md` takes it from there.

**Reply:** what works now and how to try it, what you skipped, open decisions.
