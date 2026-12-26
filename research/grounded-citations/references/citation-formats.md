# Citation formats per output target

The ledger is format-agnostic: `sources.py render --style ...` emits the block,
this file says where it goes and what the inline marker looks like.

## Markdown / chat answers

Inline `[n]` immediately after the sentence. Block at the end:

```
## Sources

[1] https://example.com/a — Page title
[2] https://example.com/b
```

`--style plain` gives a bare `Sources:` header for chat replies where a
markdown heading would be noise.

## Structured Markdown

When a template requires YAML `sources:` or a localized source heading:

1. Read the saved document. Collect the distinct numeric citations from the body independently, excluding frontmatter, code examples and bibliography entries. Compare the saved bibliography's ID → URL pairs with `sources.py render --only <comma-separated-ids>` from the same ledger; regenerating a list alone would conceal a stale delivered URL.
2. If the verifier misreads the structure, make a scratch copy without the leading YAML block. Move only the bibliography to the end under `## Sources` using the rendered entries. Preserve every prose section, including text after an inline bibliography; never truncate the body at the first source heading.
3. Run `sources.py verify <scratch-copy> --evidence` when evidence is required, otherwise `sources.py verify <scratch-copy>`. Reconcile the detected IDs and distinct count with step 1. For table-only citations, extract each cited row with its column labels into a separate scratch check as plain lines, preserving the original cells and markers. Verify that check against the same ledger and reconcile the union of prose and table IDs with the original. Do not report flattened-table statistics as prose coverage. Leave the original template and language intact; report any remaining mismatch rather than treating a clean exit as proof.

## Statistical tables

1. Retrieve the source table or official export and retain the indicator definition, units, geographic level, period labels and revision note. Do not use the page update date as the observation period.
2. Select each row by its full label or official code. Preserve missing cells and distinguish a city from a similarly named region. Reject duplicate headers and require equal header and row lengths before selecting `dict(zip(periods, cells, strict=True))[target_period]` — a dropped blank can shift every later value.
3. Attach verbatim evidence from the original row before converting decimal commas, grouping separators or scale factors. Preserve the row and header context for review. If a cell is too short, use a contiguous excerpt containing the cell, not a fabricated sentence joining nonadjacent labels and values.
4. Compute derived totals only across non-overlapping rows with the same definition, unit and period. Show the operands and label the result as calculated; a source for the inputs is not independent evidence for the estimate.

## PDF via LaTeX (`latex-pdf-report` skill)

Use `--style footnotes` and map each id to `\footnote{}` at first use, or keep
numeric markers and emit an endnotes section. For a bibliography-shaped report,
`--style bibtex` writes `@misc` entries keyed `source<N>`; cite them with
`\cite{source3}` and let BibTeX render the list.

Do not mix: either numeric `[n]` + a Sources section, or `\cite{}` + BibTeX.
Two numbering systems in one document is worse than none.

## Word (.docx, `docx` skill)

Real footnotes are preferred over inline brackets in prose documents intended
for human editing — reviewers expect Word footnotes. Keep the ledger ids as the
footnote numbers so `verify` still works on a markdown source-of-truth, and
generate the .docx from that markdown.

## Slides (.pptx, `powerpoint` skill)

Inline `[n]` in the bullet, one "Sources" slide at the end rendered with
`--style plain`. Never put a URL in a body bullet — it wrecks the layout and
can't be clicked in a projected deck.

## Spreadsheets (.xlsx)

Add a `source` column holding the id, plus a `Sources` sheet built from
`render --style plain`. Do not paste URLs into data cells.

## Wiki / multi-page output (`llm-wiki`, Obsidian)

Per-page Sources block, ids shared across pages from one ledger. Because ids
are ledger identities, `[7]` means the same page everywhere in the wiki — that
consistency is the reason not to reset the ledger between pages of one build.

## Research papers

Hand off to the `research-paper-writing` skill. Export with
`--style bibtex` into `references.bib`, then follow that skill's citation
verification (it greps `\cite{...}` against the .bib). The ledger's job ends at
producing verified URL entries; venue formatting is that skill's domain.

## Code and config artifacts

No citations inside generated code. If provenance matters, put it in the
commit message, the PR body, or a doc header — not in comments scattered
through source.


