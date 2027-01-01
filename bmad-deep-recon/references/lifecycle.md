# Refresh and Deepen

Lifecycle intents on an existing run folder.

## Freshness check

1. Use `uv run "{skill-root}/scripts/recon_kit.py" --project-root "{project-root}"` as the command prefix. Run `staleness --help` against the selected installation. Where it accepts a ledger, use `staleness "{doc_workspace}/claims.md"` with the pack's windows. For JSON input, export the latest verdict per reference with `ref`, `claim`, `class` and known `pub_date`, then run `staleness <claims.json> --windows '<months-by-class JSON>'`. Never substitute an access date for a missing publication date.
2. Inspect the JSON even on exit 1: positive `stale_count` means findings, not a failed calculation. Treat usage errors or invalid output as an incomplete check, not an empty set. Run this independently of citation and packaging checks so a freshness finding cannot silently skip later checks.
3. Reconcile returned references and publication months against the source evidence. If a previous ledger entry supplied an unsupported month, append a correction, inspect the recalculated output and exclude any inherited placeholder date from deadline decisions. Flag undated, omitted and unmapped classes as unknown, not fresh. Separate `stale: true` from the earliest future `recheck` among `stale: false` rows; `earliest_recheck` may already be in the past.

## Refresh

Open the ledger (`uv run "{skill-root}/scripts/recon_kit.py" --project-root "{project-root}" ledger "{doc_workspace}"`), then read `<folder name>.md` and `claims.md` — never re-research from scratch. Run the freshness check above. Present overdue claims and decision-critical unknowns separately. Confirm the refresh set in one exchange, re-verify just those claims, and deliver a **delta report** (confirmed / changed / overturned, new sources) appended to `<folder name>.md` with the frontmatter `updated` bumped. Claims outside the set keep their status. An overturned load-bearing claim triggers an explicit warning naming the downstream artifacts that consumed it.

## Deepen

Drill into one dimension or add a new one without touching the rest: mini plan gate, acquire → verify for that slice only (or a drafted follow-up prompt when the user's tool is better placed), merge into `<folder name>.md`, update only the synthesis sections the new material affects — a deepening that changes no conclusion says so.
