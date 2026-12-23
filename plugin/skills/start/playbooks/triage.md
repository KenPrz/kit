# Triage

Sort a list of bugs by their real state. Read-only until step 5.

1. **List** every ticket in scope, with sub-tasks and linked PRs. Read the comments too.
2. **Check** each against the current default branch, not its ticket status. Reproduce, or point to the code that proves it.
3. **Sort** each into exactly one:

   | State | Next |
   |---|---|
   | Fixed and deployed | reporter retests |
   | Fixed, not deployed | name the release it waits for |
   | PR open | review it |
   | Still broken | root cause in one line, side, proposed owner |
   | Needs info | the exact question, and who answers |
   | Not a bug | move it to features, with the reason |

4. **Group** tickets that share a cause or duplicate each other. Done when the counts add up to the list.
5. **Draft** the status changes and one short @mention comment per hand-off. **Stop** for the user's yes, post, then read them back.

Bugs the user keeps → `bug.md`, highest severity first.
