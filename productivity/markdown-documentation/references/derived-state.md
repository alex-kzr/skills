# Decision checks for rebuildable views

Trace one change through a graph, index or other derived representation. Ask only about the first unresolved choice. Treat these mechanisms as candidates to evaluate, not default architecture.

1. **Ownership.** Pick a change that affects two consumers. Identify who validates and writes the authoritative data, who maintains the derived state, who computes results and who presents them. Check whether the second consumer can compute the same result without depending on the first consumer's UI. A separate responsibility need not imply a new process.
2. **Commit boundary.** Separate a proposed change from the confirmed write. Identify what must succeed or roll back together. Check cancellation, repeated submission and failure on the last write. Distinguish repeating an operation from a genuinely new occurrence involving the same participants.
3. **Update detection.** Trace an interactive write, a background write and a crash after commit but before notification. Ask how a reader detects a missed change. If using revisions, check that all relevant writers advance the revision in the same transaction as the data, and that rollback and irrelevant edits leave it unchanged.
4. **Rebuild and publication.** Separate detection from the choice of full or incremental refresh. For a revisioned snapshot, read the revision and its inputs from the same consistent state; publish the completed data and revision together. Test a second commit during a rebuild: an older result must neither claim the newer revision nor replace a newer published result. Check recovery after a failed build. Measure rebuild latency and peak memory with old and new snapshots present before requiring incremental machinery.
5. **Freshness.** Classify continued navigation, new calculations, write validation, readback after editing and export separately. For each, decide whether a previous complete snapshot is acceptable, how to signal staleness and what happens if no suitable snapshot exists. A consistent snapshot can be stale; unavailable is not an empty result. Check current server authorization independently of snapshot age. Preserve any separately agreed offline policy.
6. **Restoration.** Distinguish a durable object from an occurrence on screen. Test both one node reachable by multiple routes and multiple occurrences of one object. For path-based identity, consider the root, mode and ordered relationship IDs with traversal direction. Test a rename, a sibling insertion, a collapsed route and a removed path. Do not move a pin to a different occurrence merely because the object matches. Leave serialization to contract design unless requested.

## Stable identities, merges and reversals

1. Trace one object through its registry entry, type-specific record, search hit and repeated display occurrences. Where a shared registry is agreed, verify one compatible subtype with the same identifier and atomic creation. Reject an incompatible subtype and a missing target. A valid address neither establishes authorization nor converts a view occurrence into an archival identity.
2. Compare two similar but distinct records with a confirmed duplicate pair. Preview affected relationships and distinguish contradictory claims that can coexist from structural blockers such as self-links, cycles or incompatible account ownership. Change an affected record before confirmation; recheck the consequences rather than applying an obsolete preview.
3. Walk a sequence of redirects through an old link, bookmark and saved view. Check current permissions and the final identity, preserve source ownership, and count the canonical entity once in calculations even when it appears on multiple paths. Choosing the surviving identity must not silently select a preferred fact or erase dissenting sources.
4. Separate failure before commit from reversal after commit. For the first, check no partial redirect, history entry or derived-state revision survives. For the second, introduce a later edit and ask what provenance would be needed to assign it safely. Keeping old records alone does not define an undo policy. Do not adopt automatic rollback, reassignment rules or an order for undoing dependent changes without approval.

## Saved views and working state

1. Trace a user opening a shared view, moving a node and returning later. Separate the named definition, the user's autosaved working state and the live records being displayed. Test with a user who can edit the shared original: permission alone must not turn navigation into publication. Specify the distinct effects of save, save as, revert and reset layout.
2. Test concurrent devices with different viewport sizes. Decide which state resumes on a known device, what a new device offers and what explicit transfer copies versus adapts. Distinguish transferring settings from live synchronization or permission to retain local data. Check account isolation on a shared device.
3. Test a burst of edits, continuous motion, hiding the tab and two saves arriving in reverse order. A quiet-period timer alone can postpone saving indefinitely; check any approved maximum interval independently. Distinguish an attempted flush from confirmed delivery. Verify that saving layout does not advance the underlying data revision.

## Archival media and versions

1. Trace a damaged original → restored copy → further edit. Check the brief and model for an asset, version and parent link before adding structures. An edit is not independent evidence for a claim about the original.
2. Distinguish uploaded versions that must survive backup and restore from rebuildable thumbnails.
3. Check which links, albums, discussions and access rules belong to the item. Bind coordinates and excerpts to the version they describe: a cropped or rotated replacement changes the frame of reference. Do not silently transfer a marker when the viewer switches versions.
4. Add a first-release check for the agreed subset without promoting a later compound media requirement wholesale.

## Search data

1. Separate responsibility for matching, ranking and explaining results from ownership of searchable facts and the authorization decision. Test two aliases of the same record and a similarly named unrelated record. A match is not evidence of identity or a relationship. Check suggestions and explanations as well as results for restricted data.
2. Distinguish indexes on authoritative data from a separately maintained search projection. Check whether the existing read interfaces meet the agreed latency target at planned volume before adding a copy. If a projection is warranted, identify the affected category, rebuild path and behavior when permissions change before refresh. Preserve the consumer contract across both approaches.

Turn the distinguishing failure case into an observable future check. Keep document verification separate from evidence that the application meets it.
