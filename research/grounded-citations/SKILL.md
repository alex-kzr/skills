---
name: grounded-citations
description: Ground answers and documents in cited, verifiable sources. Use when research, comparisons, news summaries, fact-finding, or deliverables rely on externally retrieved information and need traceable citations.
---

# Grounded Citations

Every claim taken from an outside source gets an inline numbered citation and a
`Sources:` list, Perplexity-style. A ledger script owns the `url → [n]` mapping
so the numbers and URLs come from retrieval, never from memory — the model only
ever emits small integers it was handed.

For high-stakes work the same ledger doubles as a fact-checking chain: verbatim
quotes are attached to each source (rejected unless they literally appear in
the fetched page text), claims from model knowledge are flagged `[unverified]`,
and `verify --evidence` fails any draft whose cited sources carry no evidence.

This skill covers answers in chat, written documents (markdown, PDF, docx,
slides), and research reports. It does not cover academic BibTeX pipelines —
for conference papers use the `research-paper-writing` skill, which this skill
feeds (see `references/citation-formats.md`).

## When to Use

Use whenever an answer or artifact rests on information you fetched rather than
knew:

- Research, comparisons, news summaries, "what is the current state of X"
- Any deliverable you write to disk that quotes, paraphrases, or reports
  outside facts — reports, briefs, docs, decks, wiki pages
- Fact-finding where the user will want to check your work
- Multi-source synthesis where conflicting sources must be attributed

Skip inline citations when the retrieval is incidental to another task — a
quick syntax/version lookup mid-coding, casual conversation, creative writing.
Mention a URL only if the user would plausibly want the link.

## Prerequisites

None beyond the standard toolset. `scripts/sources.py` is stdlib-only Python 3.
Retrieval comes from whatever is configured: `web_search`, `web_extract`,
`browser_navigate`, or `terminal` (curl, CLIs).

Ledger location: `$HERMES_HOME/cache/citations/ledger.json` (profile-aware).
Override per task with `--ledger <path>` or `HERMES_CITATION_LEDGER`.

## How to Run

```bash
S=~/.hermes/skills/research/grounded-citations/scripts/sources.py

uv run "$S" reset                                  # start a clean ledger
python3 "$S" add https://example.com/a --title "A"  # prints: [1]
python3 "$S" add https://example.com/b --title "B"  # prints: [2]
python3 "$S" list                                   # ledger table
python3 "$S" render                                 # Sources: block
python3 "$S" verify draft.md                        # catch bad citations
```

`add` is idempotent and URL-normalized: the same page always returns the same
id within a ledger, so ids stay stable across many search/extract rounds.

## Quick Reference

| Action | Command |
|---|---|
| Fresh ledger for a new task | `sources.py reset` |
| Register a source, get its id | `sources.py add <url> [--title T]` |
| Register several at once | `sources.py add <url1> <url2> ...` |
| Register from JSON tool output | `sources.py ingest results.json` |
| Attach verbatim evidence to a source | `sources.py quote <id> --text "exact wording" --from page.txt` |
| Show ledger | `sources.py list [--json]` |
| Render the Sources block | `sources.py render [--style markdown\|plain\|footnotes\|bibtex\|evidence] [--only 1,3]` |
| Render only what a draft cites | `sources.py render --cited-in draft.md` |
| Rewrite a draft's Sources block in place | `sources.py render --replace-in draft.md` |
| Check a draft's citations | `sources.py verify draft.md [--strict] [--min-coverage 0.6] [--evidence]` |

## Procedure

① **Reset the ledger** at the start of a task that will produce a grounded
answer or document. Skip the reset when continuing work whose ids are already
in a draft — reusing the ledger keeps the numbering stable.

② **Retrieve before registering.** Pass URLs from actual retrieval results to `sources.py add` or pipe the raw results through `sources.py ingest` before writing prose. Inspect the returned page identity and supporting passage. `add` records a supplied URL and title; its access date and successful exit do not show that a page was opened. When reusing a prior digest, credit its original evidence and date unless you actually recheck the source. Track retrieval per URL in a batch: separate inspected passages from failed requests and uninspected downloads. Never apply one successful retrieval date to the whole comparison. For manufacturer tables, use the [datasheet checks](references/citation-formats.md#technical-datasheets) before claiming compatibility. For network cost or availability comparisons, apply the [carrier tariff and coverage checks](references/citation-formats.md#carrier-tariffs-and-coverage) before extrapolating.

③ **Write cite-while-drafting.** Place the bracketed id(s) immediately after
each sentence the source supports:

```
Ice floats because it is less dense than liquid water.[1][2]
```

- No space before the bracket; each id in its own brackets.
- Max 3 ids per sentence. Cite per sentence, not one dump at the end.
- Only ids the ledger returned. Never invent an id or a URL.
- Claims from your own knowledge get no citation.
- Conflicting sources: present both readings, each with its own id.
- Quote exact figures, dates, and names as the source states them; flag gaps
  explicitly ("no source found for X") instead of smoothing them over.

④ **Append the Sources block** with `sources.py render --cited-in <draft>` so
the id → URL mapping is generated mechanically from the ledger, not retyped.
For non-markdown targets pick the matching `--style` and follow
`references/citation-formats.md` for placement (footnotes in docx, endnotes in
PDF/LaTeX, a Sources slide in decks, per-page source lists in wiki output).

⑤ **Verify before delivering** — `sources.py verify <draft>` exits non-zero on
unknown ids, on a Sources block that disagrees with the ledger, or (with
`--min-coverage`) on prose that is too thinly cited. Compare `info: stats:` with the distinct inline IDs in the saved body, excluding metadata and the bibliography. A successful exit with zero detected citations in a cited document is not verification: the parser may have treated frontmatter `sources:` as the start of the bibliography. Use the [structured Markdown check](references/citation-formats.md#structured-markdown) before claiming coverage.

⑥ **Check the outgoing answer separately.** Compare every new figure, date, feature and status claim in chat with the retrieved passage, even when the linked document passed verification. If a summary adds a target, capacity or percentage not in the checked draft, inspect the supporting passage and attach the additional evidence or omit that detail. Preserve the difference between planned capacity and observed output. Use the host’s required native citations when applicable; otherwise cite inline and end with `sources.py render --only <ids>` for the sources actually cited in chat.

## Fact-Checking Mode

For work where the reader must be able to check the chain — medical, legal,
financial, safety, disputed claims, or when the user asks for fact-checking —
upgrade from citations to evidence:

① **Attach a verbatim quote per source.** After extracting a page, save its
text to a file and attach the sentence(s) that carry each claim:

```bash
python3 "$S" quote 1 --text "Ice is about 9% less dense than liquid water." --from page1.txt
```

Save an independent capture of the retrieved page, not text composed for `quote --text`. Check the returned URL, successful retrieval, and relevant body content before extracting the quote. Use a fresh destination for each attempt; a failed download can leave a previous file intact, and a successful response can contain only an error page. Never write the proposed quote to a file and pass that file to `--from`: the script checks text membership, not origin. If retrieval fails, use another permitted capture or an independently retrieved primary source with its own ID. Keep search-result descriptions separate from page captures: `quote --from` can match an indexed snippet or generated summary without verifying the original. Never present that match as a verbatim page quote or a review of the full manual. If only a snippet is available, label it as such, limit claims to what it shows and leave omitted conditions or feature absence unverified.

Copy the quote from the capture; never retype. Use at least three whitespace-separated words or values for `quote --text`. For laws and standards, capture the operative clause and its scope and exceptions separately using the [applicability checks](references/citation-formats.md#laws-and-standards). For table cells, preserve the original numeric formatting and include contiguous neighboring cells from the same row. Check the row label, column and unit separately: a matching number alone does not establish what it measures. Follow [statistical table checks](references/citation-formats.md#statistical-tables) before aggregating figures.

② **Flag model-knowledge claims with `[unverified]`.** A load-bearing claim
you could not source gets an explicit marker instead of a citation:

```
The refactor likely predates the 2.0 release.[unverified]
```

`verify --min-coverage` counts `[unverified]` sentences as covered — the goal
is declared provenance for every claim, not a citation on every sentence.
If a key claim can be checked, check it; `[unverified]` is for what genuinely
cannot be, and a fact-check deliverable dominated by `[unverified]` markers
should say so in its summary.

③ **Cross-check disputed facts against a second independent source.** When two
sources disagree, cite both readings with their own ids and quotes, and say
which you weight and why. One source is reporting; two independent sources are
corroboration.

④ **Verify with the evidence gate and render the evidence block:**

```bash
python3 "$S" verify report.md --evidence --min-coverage 0.5
python3 "$S" render --style evidence --replace-in report.md
```

`--evidence` fails the draft if any cited source has no attached quote. The
`evidence` render style prints each source's quotes beneath its URL, so the
deliverable shows claim → source → exact supporting text with nothing taken on
faith. Use `--replace-in <draft>` to rewrite an existing Sources block in place
(idempotent — safe to re-run after attaching more quotes); `--cited-in` prints
to stdout instead. Both emit the heading `## Sources` (`--style plain` emits
`Sources:`).

**What `--min-coverage` counts.** Coverage is
`sentences with declared provenance / prose sentences`. A prose sentence is a
non-empty line fragment of 4+ words after the Sources block, headings (`#`),
table rows (`|`), and fenced code are dropped; blockquote markers are stripped.
Provenance is declared by either a `[n]` citation or an `[unverified]` marker,
so a sentence carrying both counts once. Run `verify` without a threshold first
and read the `info: stats:` line to see the counts before picking a number.

## Pitfalls

- **Registering after writing.** The ledger must be populated from tool output,
  not reconstructed from the draft — that reintroduces exactly the hallucinated
  -URL risk the numbering removes.
- **Renumbering mid-task.** Never hand-edit ids in a draft. Ids are ledger
  identities; if a draft cites `[4]`, `[4]` must stay that source. Run `reset`
  only between tasks.
- **Retyping URLs into the Sources block.** Always `render`. A hand-typed URL
  is an unverified claim.
- **Confusing an indexed offer with a current quote.** If a listing opens an app prompt or unrelated page, retain only what a captured search result literally shows, labeled as a snapshot. Do not infer stock, location, discount or checkout price. Without a captured result or supporting page, omit the number or use an explicitly hypothetical input. Carry that qualification into any calculated total.
- **Over-citing.** Three ids on a sentence is the ceiling; a citation on every
  clause makes text unreadable and hides which source carries the load.
- **Citing the ledger in code/config artifacts.** Source comments belong in
  prose deliverables and doc headers, not inside generated code.
- **Parallel subagents.** Each subagent has its own working directory; point
  them all at one ledger with `--ledger` (or `HERMES_CITATION_LEDGER`) if their
  outputs get merged, otherwise their ids will collide.
- **Treating one quote as proof of an entire comparison row.** Check each field against its own source: exact model and optional features against manufacturer documentation; price, included parts and stock against the same seller listing. Keep product-card boundaries when extracting catalog text — a neighboring model's price or stock label can otherwise match on the same page. Label accessory totals as calculations, not installed quotes.
- **Using `[unverified]` as an escape hatch.** It marks the rare claim that
  genuinely cannot be sourced; if most sentences carry it, the task needed more
  retrieval, not more markers.
- **Hand-editing the Sources block.** Use `render --replace-in <draft>`; slicing
  the file yourself risks a stale or duplicated block that `verify` then flags.

## Verification

```bash
python3 "$S" verify report.md --strict --min-coverage 0.5
```

Report the scope actually checked: section or whole document, distinct IDs, and any evidence or coverage gate used. A passing structural check establishes marker and bibliography consistency for the checked text, not retrieval, claim support or freshness. Even `--evidence` checks for an excerpt per source, not whether each claim follows from it. Read the warnings even when the
exit code is 0 — uncited registered sources usually mean a claim lost its
attribution during editing.


