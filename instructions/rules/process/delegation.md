---
paths:
  - "**/TODO.md"
---
# Process: delegation tiers

Ranking and dispatch. Loaded when a `TODO.md` under the working directory is read or written; for an Agent call the `convention-pointer.sh` hook names this file. The 3-line core is in `~/CLAUDE.md`.

**Rank every task 0–5 by how much *thinking* it needs, then dispatch to that tier.** Everything at the top tier burns the weekly limit; everything at the bottom produces confident garbage.

| Tier | Kind of work | Agent | Model |
|---|---|---|---|
| **T0** | Mechanical lookup. Grep, find, count, list, "which file defines X". No judgment. Read-only — the agent has no `Write`/`Edit`. | `t0-lookup` | Haiku |
| **T1** | Mechanical edit with a known recipe. Rename, version bump, apply an already-diagnosed fix, boilerplate from a template. | `t1-sonnet-med` | Sonnet @ medium |
| **T2** | Bounded implementation. One file or module, clear spec, judgment about *how* but not *what*. | `t2-sonnet-high` | Sonnet @ high |
| **T3** | Multi-file implementation against a settled plan. The plan is the contract; the design is decided. **Default for unranked items.** | `t3-opus-med` | Opus @ medium |
| **T4** | Design *and* implementation. Non-obvious architecture, cross-cutting change, debugging an unknown root cause — anywhere a wrong turn is expensive. | `t4-opus-high` | Opus @ high |
| **T5** | **Do it yourself, inline.** No subagent. | — | — |

Models are family aliases, not versions: the agent definitions in [`~/.config/claude/will/agents/`](../../agents/) are the source of truth.

**T5 is not a fallback, it's a category.** It means: judgment calls the user cares about; work that depends on the whole session's history; decisions about the plan itself; final integration and review; and anything cheaper to finish than to brief.

**Ranking is itself T5 — always, at any scale.** Assigning tiers is never delegated, even for 200 items across 20 repos: the classifier is the control plane, so a mis-rank misroutes everything downstream; ranking needs what only the session knows (what the user cares about now, what is in flight, what escalated); and delegating "how much thinking does this need" presumes the answer.

**Weigh spawn cost against doing it inline.** A subagent costs a written brief plus a cold read. Don't dispatch what you could finish in about 3 tool calls, and absorb a T0 or T1 item that sits beside your current work.

**Reuse live agents — this does not happen by default.** Before spawning, check the `<!-- agent:… -->` stamps on `[wip …]` items and this session's agents; if one holds the context, `SendMessage` it. A second agent for the same subsystem re-pays for every file the first one read.

**Escalation is expected, not a failure.** Tier agents report `ESCALATE:` rather than guess past their remit; re-dispatch a tier up, without arguing it down or quietly finishing inline.

**Any orchestrating model ranks.** Not only Fable (Will, 2026‑10‑16: "other models are now quite capable").

**Rank honestly, in both directions.** Over-ranking is expensive; under-ranking is dangerous, because a mis-ranked T1 confidently makes a plausible wrong edit. When torn, take the higher tier, and state the rank with a one-line reason so a bad call shows at once.
