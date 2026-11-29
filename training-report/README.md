# B.Tech Training Report — Typst Template

## Compile

From this directory:

```bash
typst compile main.typ training-report.pdf
```

## Customise

1. Edit `variables.typ` first. It contains student, college, organisation, mentor, date, and report-title fields.
2. Replace bracketed placeholders in the front pages and chapter files.
3. Add screenshots and diagrams under `assets/figures/` and reference them from the relevant chapter.
4. Add only verified work, results, and implementation details. Do not describe a form as production-deployed unless it actually was.
5. Confirm the required reference style against the department's sample/instruction sheet.

## Formatting notes

- A4 paper; left margin 3.5 cm, top 2.5 cm, right and bottom 1.25 cm.
- Times New Roman, 12 pt body text, British English, double-spaced body paragraphs.
- The title page has no page number; preliminary pages use lower-case Roman numerals; the main report restarts at Arabic page 1.
- Chapter 1–4 headings and required chapter order are included.
- The template includes list-of-figures/list-of-tables placeholders and a starter nomenclature table.

## Important final checks

- Confirm Times New Roman is installed and available to Typst on the machine used for compilation. Otherwise Typst may substitute another font.
- Check that the department accepts the exact title-page layout and reference style.
- Table content should be set to 10 pt and single spacing; figure captions belong below figures and table captions above tables. Apply these conventions consistently when adding material.
- Keep the abstract and conclusion to one page each.
