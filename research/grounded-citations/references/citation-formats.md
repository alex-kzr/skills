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

1. Read the saved document. For a scoped check, match exactly one full heading line outside code fences and include its descendants up to, but not including, the next heading of equal or higher rank. Never split on a bare numbered heading prefix — a deeper heading can contain the same substring and silently drop later citations. Check that the final expected child is in the slice. Collect distinct numeric citations from the body independently, excluding frontmatter, code examples and bibliography entries. Resolve their ID → URL pairs against the saved document's full bibliography, including entries declared in other sections. Compare with `sources.py render --only <comma-separated-ids>` from the same ledger; regenerating a list alone would conceal a stale delivered URL.
2. If the verifier misreads the structure, make a scratch copy without the leading YAML block. Move only the bibliography to the end under `## Sources` using the rendered entries. Preserve every prose section, including text after an inline bibliography; never truncate the body at the first source heading.
3. Run `sources.py verify <scratch-copy> --evidence` when evidence is required, otherwise `sources.py verify <scratch-copy>`. Reconcile the detected IDs and distinct count with step 1. For table-only citations, extract each cited row with its column labels into a separate scratch check as plain lines, preserving the original cells and markers. Verify that check against the same ledger and reconcile the union of prose and table IDs with the original. Do not report flattened-table statistics as prose coverage. Leave the original template and language intact; report any remaining mismatch rather than treating a clean exit as proof.

## Technical datasheets

1. Capture the exact manufacturer document to a fresh scratch path with `curl -fsSL -o "$pdf" -w '%{http_code} %{url_effective}' "$url"`. Check the destination and document identity. If a text reader misclassifies the extracted file, inspect `pdftotext -layout -nopgbrk "$pdf" -` directly. For ambiguous columns, inspect the original page visually before quoting values.
2. Match the order code, fitted option, document revision and operating conditions to each table row. Keep nominal, guaranteed and conditional ranges distinct; do not extend an accuracy claim to an entire operating range. When a claim compares two products, attach evidence for both operands and label differences as calculations.
3. Distinguish a candidate match on paper from a tested substitution. Inspect the applicable interface and installation constraints, not just matching labels. If a source is unavailable, use a previously inspected passage only for the fields it actually covers; omit or flag unsupported fields in both the artifact and chat.
4. For an embedded device profile, cite the manufacturer's register map in the surrounding prose and check the saved example separately — citation coverage excludes fenced blocks. Parse JSON with `json.loads` or YAML with a safe loader, then compare each claimed field against the applicable revision: physical port, protocol, function, address convention, data width, signedness, byte order, units, scaling and exceptional values. Recalculate a published example and check an error value before conversion. Label invented schema fields and site settings as illustrative. Report syntax, source agreement and physical testing separately; comparing parsed content only with the object used to generate it cannot validate the mapping.

## Laws and standards

1. Open the issuing authority’s text. Match the jurisdiction, instrument, applicable edition, effective status, annex and clause. Read the scope, definitions and exclusions before applying the clause to a specific site, device or operation. Do not extend a building rule to outdoor equipment or an operating permission to import without a separate basis.
2. In a long or multilingual text, locate the original-language phrase in the retrieved capture with `search_files`, then inspect the enclosing numbered clause and neighboring paragraphs. Use the original passage, not its translation, for `sources.py quote`. Attach the relevant scope or exception as a second excerpt from the same source — a single matching sentence can pass `verify --evidence` while omitting a decisive exclusion.
3. Separate the requirement, the facts needed to establish applicability, and the design recommendation. Cite foreign engineering guidance only for the mechanism it explains, not as local law. If the installation class or applicable edition is unresolved, state the missing check rather than claiming approval or exemption.

## Carrier tariffs and coverage

- Match the operator, country, customer class, billing mode and exact plan row. Distinguish notice publication, effective date and availability to new customers. Check whether the intended device and usage qualify before presenting an actionable price.
- Cite the recurring fee and included allowance separately from the scenario assumptions. Label extrapolations conditional on unchanged rates and sufficient allowance; do not describe a fee difference as net savings.
- Match the coverage evidence to the same operator and technology. Another provider's map can illustrate mapping limits, not validate the chosen network. Separate predicted coverage from reception measured at the installation point.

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


