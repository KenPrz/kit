# Bug

1. **Check the report.** It needs steps, expected, actual, and evidence. Missing pieces → try to reproduce anyway. Still stuck → draft the question for the reporter and stop; never invent steps.
2. **Reproduce** it yourself on the surface where it was reported. Search for sibling reports with the same cause.
3. **Find the cause** with the `diagnosing-bugs` skill. Done when runtime evidence confirms one mechanism and you can name the file and function.
4. **Pick who fixes it.** Others will → `tickets.md`, with the root cause in each ticket. You will → continue.
5. **Fix** the pattern everywhere it occurs. Commit the failing test, then the fix.
6. **Prove it:** the original reproduction passes, and the new test goes red when the fix is reverted. Bad data already saved needs its own repair.
7. **Open the PR** as in `feature.md` step 8.

**Reply:** what was broken, root cause, fix, and the failing-then-passing output.
