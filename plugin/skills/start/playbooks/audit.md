# Audit

A read-only check of one area. Change no code, tickets or data.

1. **Set the question** and the yardstick: a spec, a design, a reference product, the official docs, or the repo's own rules. No yardstick → propose one.
2. **List** everything in scope first (screens, endpoints, files), so coverage can be counted.
3. **Check** every item against the yardstick. Follow the real path; a rule in the code that nothing calls is a finding.
4. **Prove** each finding with a file and line, a request and response, or a screenshot. Then try to disprove it. Label what you could not run as unverified.
5. **Write** `audits/YYYY-MM-DD-<topic>.md` in the workspace: the verdict in two sentences, then findings by severity, each with evidence, effect and smallest fix. End with what was not checked.
6. **Hand over** the verdict, the top 5 and the decisions only the user can make. The user picks what continues to `tickets.md` or `bug.md`.
