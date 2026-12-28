# Figures

Adapted from [diagram-design](https://github.com/cathrynlavery/diagram-design) (MIT, Cathryn Lavery).

Draw only if it teaches more than a paragraph or a table would.

- Inline SVG, `viewBox` 640 wide. No scripts, `foreignObject` or web fonts. Set colors and fonts as attributes on each element.
- Black, white and grey. Shape or a label carries meaning, never shade alone.
- At most 9 boxes and 12 arrows. More → an overview and a detail figure.
- Flowchart: rounded ends, rectangle steps, diamond decisions. Label every branch. Top to bottom.
- Arrows: right angles only, drawn before the boxes. They never share a line, cross an unrelated box, or touch their label.
- Data chart: bars start at zero, one y-axis, values labelled directly, units and source in the caption. Real data only.
- `<title>` and `<desc>` in every SVG.

Check: `python3 scripts/verify_geometry.py doc.html` (from the skill's directory), then look at the page image.
