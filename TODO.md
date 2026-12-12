# TODO — biohack-claude

Backlog for the plugin marketplace: the 16 plugins under `plugins/`, their skills,
commands and hooks, and `marketplace.json` itself.

Note that `plugins/tiered-todo/` is **generated** — everything in it except `README.md`
is assembled from the live files by `~/python-tui-lib/scripts/bundle-tiered-todo.sh`
(`task bundle-todo`). Work on it belongs in `~/python-tui-lib` or `~/.claude/`, not here;
items here should be about publishing, packaging, or the marketplace entry.

**Status markers:** `[ ]` open · `[wip]` in progress · `[verify]` implemented, verification
not yet run+recorded · `[x]` done (`## Done` only). The bracket also carries a delegation
tier, tier last — `[T4]`, `[wip T2]`, `[verify T3]`. Unranked items dispatch at the `T3`
default. See `~/CLAUDE.md` — Delegation.

## Open

- [ ] **Publish `house-rules` and `instructions/`.** After Will reviews the files going public: push this repo, run `task check-source-links` in biohack.net, then `task bump`. See [plan](docs/plans/2026-12-12-share-claude-instructions.md).
- [ ] **Split `AGENTS.md` for publication.** Move its personal and legal facts into a private file it points to, so the rest can join `instructions/`. See [plan](docs/plans/2026-12-12-share-claude-instructions.md#follow-ups).
- [ ] **Review memories before the next memory sync.** The fixed sync path would add 219 memories and delete 145, many personal (tax, visa, legal, people); draft `memories/.shareignore` first. See [plan](docs/plans/2026-12-12-share-claude-instructions.md#follow-ups).

## Watch

_Nothing being watched._

## Parked

_Nothing parked._

## Done

_Nothing recorded yet._


## Inbox — auto-captured plan deferrals

_Auto-added from plan "Out of scope"/"Deferred" sections at commit time. Triage each into M1/M2/etc. and delete it here — it will not come back._

<!-- BEGIN auto-captured-deferrals (managed by audit-plan-deferrals.sh — triage these into the curated sections above; the fingerprint ledger means a deleted item is NOT re-added) -->
- [ ] **(triage)** Reviewing the five months of memories the fixed sync path would pull into `memories/` (many are personal); `task sync -- --only instructions` avoids them until `memories/.shareignore` is updated. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:4374b14d98dc4241 -->
- [ ] **(triage)** `bundle-tiered-todo.sh` also reads `~/.claude`; same fix, separate change. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:4ea2a81c69aa42e9 -->
- [ ] **(triage)** A hooks plugin for `md-nbsp-lint`, `convention-pointer` and `tf-blocker` (they depend on python-tui-lib). — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:84c0fecddef87521 -->
- [ ] **(triage)** Automatic updates via a SessionStart hook, as the prior art does. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:024b83269c118115 -->
- [ ] **(triage)** **Split `AGENTS.md`.** Move its personal and legal facts into a private file it points to, so the rest can be published with `instructions/`. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:c020742b7c556ba3 -->
- [ ] **(triage)** **Review memories before the next memory sync.** With the path fixed, `task sync -- --only memories` would add 219 files and delete 145; many are personal (tax, visa, legal, people). Draft `memories/.shareignore` first. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:c6d6afcfff3880b3 -->
<!-- END auto-captured-deferrals -->
