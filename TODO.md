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

- [T4] **Make `instructions/` publishable.** Rewrite it for a stranger instead of copying it verbatim: links that resolve (19 of 47 do not), no local tools (72 mentions), no dated quotes or personal examples (passport packets, Thai, `฿`), harness rules left out. The work lives on the unpushed local branch `publish-prep`; main ignores `/instructions/` until then. See [plan](docs/plans/2026-12-12-share-claude-instructions.md).
- [T3] **Test `house-rules` end to end.** `/plugin install` from the marketplace into a clean `CLAUDE_CONFIG_DIR`, run the installer, confirm the rules load; fix the plan's failing step 4. On `publish-prep`. See [plan](docs/plans/2026-12-12-share-claude-instructions.md).
- [T5] **Publish `house-rules` and `instructions/` after Will's review.** Write the README section for a stranger (what it is, who it is for, what it assumes), drop `/instructions/` from `.gitignore`, merge `publish-prep`, push, `task check-source-links`, `task bump` in biohack.net (its card commit `fd219eb` is pushed but not deployed). Ask about the push by name: this repo is public.
- [T5] **Review memories before the next memory sync.** The fixed sync path would add 219 memories and delete 145, many personal (tax, visa, legal, people); draft `memories/.shareignore` first. See [plan](docs/plans/2026-12-12-share-claude-instructions.md#follow-ups).

## Watch

_Nothing being watched._

## Parked

_Nothing parked._

## Done

_Nothing recorded yet._


## Inbox — auto-captured plan deferrals

_Auto-added from plan "Out of scope"/"Deferred" sections at commit time. Triage each into M1/M2/etc. and delete it here — it will not come back._

<!-- BEGIN auto-captured-deferrals (managed by audit-plan-deferrals.sh — triage these into the curated sections above; the fingerprint ledger means a deleted item is NOT re-added) -->
- ✅ 2026-12-12 — [agents-md-split] Personal, legal and local facts moved to `~/AGENTS.private.md`; public half syncs to `instructions/` with a leak guard. See [plan](docs/plans/2026-12-12-share-claude-instructions.md#follow-ups).
- ✅ 2026-12-12 — [tiered-todo-config-dir] `bundle-tiered-todo.sh` reads `$CLAUDE_CONFIG_DIR` and inlines `rules/process/`. See [plan](docs/plans/2026-12-12-share-claude-instructions.md).
- [ ] **(triage)** A hooks plugin for `md-nbsp-lint`, `convention-pointer` and `tf-blocker` (they depend on python-tui-lib). — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:84c0fecddef87521 -->
- [ ] **(triage)** Automatic updates via a SessionStart hook, as the prior art does. — _from [2026-12-12-share-claude-instructions.md](docs/plans/2026-12-12-share-claude-instructions.md)_  <!-- fp:024b83269c118115 -->
<!-- END auto-captured-deferrals -->
