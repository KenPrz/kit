# Tickets

Use the tracker's connected tools (`TRACKER`). Its project fields, statuses and templates win over the shape below: read two recent good tickets first.

1. **Cut** the work into tickets one person can finish and verify alone. Split by side (API, web) when different people own them.
2. **Order** them. Add a blocking link only for a real dependency or shared files. Settle a shared contract now and write it on both tickets.
3. **Draft** each one, short, one idea per line:
   ```
   Problem: what is wrong or missing, and for whom
   Repro: numbered steps (bugs)
   Expected: one line
   Approach: numbered steps, `paths` in backticks
   Deploy: migrations, seeders, config (only when needed)
   Acceptance criteria: 3–5 checks a tester can run
   ```
   Leave out estimates.
4. **Show** the user the full list with titles, owners and links. **Stop** for a yes.
5. **File** them, then read each back to confirm it landed with the right owner, sprint and links. Give the user the list grouped by person, in work order.
