# Onboard

Learn a codebase well enough to work in it. Done when it runs here and a fresh session could start work from the guide alone.

1. **Workspace.** Several repos → `../../../scripts/workspace.sh "$WORK" <git-url> ...` (path from this file's directory). It clones them side by side and adds the shared files; rerun it to add a repo. The shared files stay in a local git repo: add a remote only when the user names one the employer allows. One repo → clone it into `$WORK`.
2. **Read** each repo's guide, manifest, CI files, schema and last 20 merged PRs. Several large repos → one subagent each, returning conclusions with file paths.
3. **Run it.** Follow the written setup and note every place it is wrong. Before any setup, seed or `make` command, read what it does: some wipe data or point at live databases. Fill in `make up` with the order that works.
4. **Follow one real request** from the screen to the database and back. Write down how the parts talk.
5. **Write the guide** in the workspace `CLAUDE.md`: the map, ports, commands you ran successfully, how the parts talk, and dangers. Keep to what a reader cannot find by looking. A repo's own missing guide is a PR to propose, not a file to drop in.
6. **Collect the language.** Domain words the code and team use go in `CONTEXT.md`, each with the words to avoid.
7. **Test the guide:** a fresh subagent with only the guide says how to run, test and change one feature. Fix what it gets wrong.

**Reply:** what runs and how, what is broken in the setup, open questions for the team, and one small first ticket.
