---
paths:
  - "**/TODO.md"
  - "**/docs/plans/**"
  - "**/plans/**"
---
# Process: TODO.md and plans

How `TODO.md` files and plan verification work. Loaded when a `TODO.md` or a plan under the working directory is read or written. The `/todo`, `/next` and `/verify` commands follow this file, and the tiered-todo plugin inlines it.

**Never reformat a file we didn't write.** In a fork of someone else's project, `TODO.md` is *their* roadmap. Sweeping it into our four-bucket model rewrites a file we don't own, injects our delegation-tier vocabulary into a foreign repo, and conflicts on every upstream sync. `todo-lint.py` reports this as `not-ours` and `todo-init.sh` refuses; both test whether the file's **first** author is us, not whether we dominate the repo. Track our own work in `docs/` or a differently-named file. (`~/tilemap-studio` is the case that taught us — a fork of Rangi42/tilemap-studio whose `## Features` wishlist Rangi wrote in 2019, swept and pushed by mistake before the check existed.)

**Plan verification format.** Keep the original numbered verification steps exactly as written in the plan. Below each step, paste the raw command output in a code block, then a PASS/FAIL note. Don't reorganize, rename, or summarize the steps — the steps are the spec, the output is the evidence.

**TODO done section.** When completing a TODO item, remove it from `## Open` entirely and insert it at the **top** of `## Done` as one tight line (~130 chars including prefix): `- ✅ YYYY-MM-DD — [slug] what was done. See [plan](../../../../../path).` Never leave `✅` in `## Open`. Done lines carry no tier — the tier is a dispatch input, not a historical record — and any `<!-- agent:… -->` stamp is stripped on the way.

**Adding TODO items.** Use the `/todo` command if available; otherwise append to the relevant section manually. Rank every new item 0–5 (see **Delegation**) and write the tier into the marker.

**`[verify T<n>]` items.** Run each numbered step from the linked plan's verification section, paste raw output in a code block below each step, add PASS/FAIL, write it back to the plan file, then promote to Done if all pass. On failure leave the marker unchanged.

**Scaffolding and conformance.** New projects get their `TODO.md` from the shared template — `bash ~/python-tui-lib/scripts/todo-init.sh [DIR]`, which refuses to clobber an existing file (migrate a legacy one with `/todo sweep` instead). `--plan TOPIC` also scaffolds `docs/plans/YYYY-MM-DD-<topic>.md`; `--task` prints the `task todo:lint` / `todo:fix` / `todo:stale` snippet. Templates live in [`~/python-tui-lib/templates/todo/`](../../../../../python-tui-lib/templates/todo/).

Conformance is checked by [`todo-lint.py`](../../../../../python-tui-lib/scripts/todo-lint.py), a global `PostToolUse` hook. **Errors block**: a stray `✅` outside `## Done`, an unranked open item, a missing bucket, a tier on a Watch bullet. **Warnings advise**, because some are unfixable without inventing data (a Done line with no date, plan or commit). Opt a file out per check with `<!-- todo-lint: disable=stray-done -->`. Run `task todo:lint`, or `--fix` for the mechanical subset, which never assigns a tier.

**TODO marker grammar.** The status bracket carries status *and* delegation tier, tier last, both optional (a `## Parked` bullet may keep a bare tier, `- [T3] …`, the rank at parking time — re-check it on unpark):

| Marker | Meaning |
|---|---|
| `- [ ]` | open, unranked — dispatched at the `T3` default |
| `- [T4]` | open, tier 4 |
| `- [wip T2]` | in progress, tier 2 |
| `- [verify T3]` | implemented, verification not yet run + recorded |
| `- ✅` | done — lives in `## Done` only |

A `[wip …]` item carries the dispatched agent's id as `<!-- agent:a7a12a… -->`, invisible when rendered, so a long run can re-message the agent that holds the context. The canonical parser is `TASK_RE` in [`~/python-tui-lib/tuilib/todo_format.py`](../../../../../python-tui-lib/tuilib/todo_format.py); consumers import it, and `todo-lint.py` enforces the grammar.
