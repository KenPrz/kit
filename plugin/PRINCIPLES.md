# Principles

Adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT, Lauren Tan). Every playbook runs under these. Where one shaped a decision, name it and the choice it changed.

**Build less**
- **Laziness.** The smallest change that solves the problem. Reuse before writing.
- **Subtract first.** Remove dead weight, then build on the simpler base.
- **Data shape first.** Name the types and states before writing logic. Make the illegal state impossible instead of guarding against it.

**Prove it**
- **Prove it works.** Run the real thing: the screen, the endpoint, the actual row. A passing compile, a script that printed "ok" and a subagent's report are proxies. Inconclusive is not a pass.
- **Fix root causes.** Reproduce, then trace to the first place the system went wrong. A guard is a fix only when the state it handles is legitimate.
- **Verifiable units.** One small change, one check, then the next. The failing test lands before its fix.
- **Tests that can fail.** Assert exact observable values. Revert the fix and watch the test go red.

**Run it**
- **Keep moving.** Reversible work goes ahead; show the result. The stops are in the router's Hard rules.
- **Guard the context.** Bulk reading goes to subagents, which return conclusions. You review their diff yourself.
- **Encode the lesson.** The second time an instruction is needed, turn it into a script, lint or check.
