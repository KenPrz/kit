---
name: docs
description: Use when the user asks to make, write or turn something into a document or PDF (a memo, statement, proposal, guide, list of prerequisites or blockers, requirements summary, client hand-over). Makes a formal memorandum. Triggers on "make a document", "formal document", "in pdf", "make a PDF of this".
---

# kit: docs

Every document is a **formal memorandum**: A4, serif, black and white, numbered paragraphs, annexes, no logo. Start on it without asking about style. The user names another skill or style → use that instead.

**Ask** (one AskUserQuestion call, only what the request and the conversation do not already say):

- Head rows: Prepared by (name and role), Submitted to, Reference line. One question; offer your best reading as the first option
- Confidential mark? `[No]`
- Signature block? `[No]`

The date is today. The file goes where the project keeps its documents, named after the title in kebab-case; say the path in your report.

**Write** one HTML file next to where the PDF belongs. Start from `assets/formal-template.html` in this skill's directory and paste the whole of `assets/formal.css` into its `<style>` element. Never change the pasted styles and never add per-document styles; a missing component is a question for the user.

| Part | Rule |
|---|---|
| Title block | `.doc-title` in capitals, `.doc-sub`, the four `memo-head` rows, then `hr.rule` |
| Sections | `h2` with Roman numerals: `I. Purpose`, `II. …`. `h3` for a sub-heading |
| Body paragraphs | `p.np`, numbered 1, 2, 3 … through the whole body, never restarted per section |
| Lettered points | `ol.sub` under the paragraph that introduces them |
| Tables | `table.grid` with `<thead>`, a `p.tcap` caption (`Table 1. …`), at most 5 columns |
| Figures | `figure.fig` with inline SVG and a `p.fcap` caption (`Figure 1. …`). Read `assets/figures.md` first |
| Annexes | `section.annex` with `id="annex-a"`; each starts a new page. Steps for a person go here as `ol.steps`, not in the body |
| Annex references | Every "Annex A" in the text is `<a href="#annex-a">Annex A</a>`, in the body and in other annexes |
| Confidential | `<body class="confidential">` plus the `p.class-mark` line. Not confidential: neither |
| Signature | `div.signature` at the end of the body, only if the user asked for it |

Prose: load the `documenting` skill. Persons by role unless the user gives names. Do not invent facts, dates or names; ask or leave the row out.

**Build and check:**

```bash
uvx weasyprint doc.html doc.pdf
pdfinfo doc.pdf | grep Pages
pdfinfo -dests doc.pdf            # one line per annex id
pdftoppm -r 60 -png doc.pdf "$SCRATCH/doc-page"   # your scratch directory; then look at every page image
```

Look at the page images before you report: a table that runs off the page or a wrong paragraph number shows only there. Report the PDF path, the page count, and each choice you made that the user did not state.

## Common mistakes

| Mistake | Fix |
|---|---|
| Word file or LibreOffice export | The memorandum is HTML rendered by WeasyPrint. The user asks for Word → build the PDF first, then ask what the Word copy is for |
| Paragraph numbers restart in each section | One count for the whole body |
| "See Annex B" as plain text | Link it to the annex id |
| Annex letters changed, references not | After a rename, search every `Annex ` in the file |

## Log

Follow `../../LOGGING.md` (from this skill's base directory).
