# Home — Shared Development Guide

This file cascades into every project under `~/`. Project-specific `CLAUDE.md` files extend or override it.

---

## Rule files

Rules that are not core live in [`~/.config/claude/will/rules/`](rules/), which Claude Code loads
in every project: files without `paths:` at launch, the rest when a matching file under the working directory is read
or written. Add a new aesthetic, single-language or harness rule to its file, not here.

- **Aesthetics**, how output looks: [output](rules/aesthetics/output.md) (always),
  [documents](rules/aesthetics/documents.md) (docs). Codex reads both too, through
  [`AGENTS.md`](AGENTS.md), so they hold every aesthetic rule for either agent.
- **Languages**, rules that mean nothing outside one language: [bash](rules/languages/bash.md),
  [awk](rules/languages/awk.md), [markdown](rules/languages/markdown.md),
  [mermaid](rules/languages/mermaid.md).
- **Domains**, rules for one kind of work: [infrastructure](rules/domains/infrastructure.md)
  (Terraform, AWS, deploy scripts), [upstream](rules/domains/upstream.md) (contributions to
  other people's projects).
- **Harness**, workarounds for how a tool behaves today, each with a re-check:
  [Claude Code](rules/harness/claude-code.md) (always),
  [md renderer](rules/harness/md-renderer.md) (also the `task md` workflow),
  [Stitch](rules/harness/stitch.md) (always).

A path-scoped file does not load for files outside the working directory, before a new file's first write, or for
a Bash command: read it directly then. The `convention-pointer.sh` hook names the file for the Bash commands it
knows (Terraform, AWS, upstream git, and the bash and awk gotchas). `task claude:loads -- DIR` lists what loads
in a directory, and why.

---

## Workflow

**Plan-first.** Before any non-trivial implementation, write `docs/plans/YYYY-MM-DD-<topic>.md` and add a `TODO.md` entry. The plan is the contract; code follows it. Scaffold both with `bash ~/python-tui-lib/scripts/todo-init.sh --plan "<topic>"`.

**Plans need mockups.** Any change with a visible surface — UI, a rendered page, a CLI's on-screen output, a TUI pane, a generated document — carries mockups in the plan's **co-named bundle directory**: `docs/plans/2026-07-27-topic.md` alongside `docs/plans/2026-07-27-topic/`. `md-to-html.sh` renders that directory as an asset panel at the bottom of the page and embeds each self-contained `.html` as a **live sandboxed iframe**, so a reviewer sees the mockup running rather than reading a description of it. Rules: inline CSS/JS only (external and relative refs are not inlined and come out blank), design to a **1440×900** logical canvas, ship a same-basename `.png` beside each `.html`, stay under 512 KB per file and 8 MB per bundle. Reference them in the body as linked thumbnails — `[![alt](topic/screen.png)](topic/screen.html)` — and show the real states (empty, loaded, error, narrow), not just the happy path. Start from [`templates/todo/mockup.html`](python-tui-lib/templates/todo/mockup.html). If the change genuinely has no visible surface, say so in one line and drop the section.

**Plans need diagrams, too.** Every plan whose change connects more than one part carries Mermaid diagrams of the mechanism, not only prose: a **flow** from entry point to outcome, a **sequence** when order or timing matters, a **state diagram** when something has modes, and for a command-driven workflow the commands or actions each step produces. Put each beside the text it explains, then open the rendered page and confirm every one drew: `md-to-html.sh` falls back to a plain code block and prints `Warning: mermaid.ink render failed` when one does not (line-break and `@` rules are in [mermaid.md](rules/languages/mermaid.md)). A plan missing its mockups or its diagrams is not ready for review (Will, 2026‑10‑17: "plans need mockups and diagrams").

**Never reformat a file we didn't write.** In a fork of someone else's project, `TODO.md` is *their* roadmap. Sweeping it into our four-bucket model rewrites a file we don't own, injects our delegation-tier vocabulary into a foreign repo, and conflicts on every upstream sync. `todo-lint.py` reports this as `not-ours` and `todo-init.sh` refuses; both test whether the file's **first** author is us, not whether we dominate the repo. Track our own work in `docs/` or a differently-named file. (`~/tilemap-studio` is the case that taught us — a fork of Rangi42/tilemap-studio whose `## Features` wishlist Rangi wrote in 2019, swept and pushed by mistake before the check existed.)

**When suggesting next steps**, pull from the project's `TODO.md` rather than prompting open-ended.

**Plan verification format.** Keep the original numbered verification steps exactly as written in the plan. Below each step, paste the raw command output in a code block, then a PASS/FAIL note. Don't reorganize, rename, or summarize the steps — the steps are the spec, the output is the evidence.

**Only commit your work.** Other agents and people work the same trees. Stage only the files you changed and check `git diff --cached` before committing. When someone else's change is already staged, commit with `git commit --only <your files>`: a bare `git commit` swept a foreign `.history/SKILL.md` into two commits on 2026‑10‑31. `--only` takes each named file's whole working copy, so when someone else has unstaged hunks in a file you changed, stage `HEAD` plus your hunks alone (`git add -p` is interactive): snapshot the file before your first edit, apply `diff -u <snapshot> <file>` with `patch` to a copy of `git show HEAD:<file>` (or redo your edit in that copy when the patch's context holds their lines), then run `git update-index --cacheinfo <mode>,$(git hash-object -w <copy>),<file>`. Confirm `git diff --cached` shows only your hunks and `git diff` only theirs, and test the staged version (2026‑11‑22, `disk-hygiene.sh`).

**When nobody is left, the leftovers are yours.** Work is abandoned when no running Claude or Codex process has its working directory in the repo (`readlink /proc/<pid>/cwd`), no `ListAgents` session names it, no `[wip …]` item carries a live agent stamp, and no leftover file changed in the last day. Then commit what is worth keeping, one commit per piece of work, saying it was left behind and by whom; delete what is regenerable or already on a remote (build output, caches, worktrees whose commits are pushed); report both lists. Commit before deleting, and commit when unsure. Never delete uncommitted source or unpushed commits, and keep upstream branch trees until their PR merges (Will, 2026‑11‑22: "take responsibility and clean up and commit what's needed and delete what needs to go").

**TODO done section.** When completing a TODO item, remove it from `## Open` entirely and insert it at the **top** of `## Done` as one tight line (~130 chars including prefix): `- ✅ YYYY-MM-DD — [slug] what was done. See [plan](path).` Never leave `✅` in `## Open`. Done lines carry no tier — the tier is a dispatch input, not a historical record — and any `<!-- agent:… -->` stamp is stripped on the way.

**Adding TODO items.** Use the `/todo` command if available; otherwise append to the relevant section manually. Rank every new item 0–5 (see **Delegation**) and write the tier into the marker.

**`[verify T<n>]` items.** Run each numbered step from the linked plan's verification section, paste raw output in a code block below each step, add PASS/FAIL, write it back to the plan file, then promote to Done if all pass. On failure leave the marker unchanged.

**Scaffolding and conformance.** New projects get their `TODO.md` from the shared template — `bash ~/python-tui-lib/scripts/todo-init.sh [DIR]`, which refuses to clobber an existing file (migrate a legacy one with `/todo sweep` instead). `--plan TOPIC` also scaffolds `docs/plans/YYYY-MM-DD-<topic>.md`; `--task` prints the `task todo:lint` / `todo:fix` / `todo:stale` snippet. Templates live in [`~/python-tui-lib/templates/todo/`](python-tui-lib/templates/todo/).

Conformance is checked by [`todo-lint.py`](python-tui-lib/scripts/todo-lint.py), a global `PostToolUse` hook. **Errors block**: a stray `✅` outside `## Done`, an unranked open item, a missing bucket, a tier on a Watch bullet. **Warnings advise**, because some are unfixable without inventing data (a Done line with no date, plan or commit). Opt a file out per check with `<!-- todo-lint: disable=stray-done -->`. Run `task todo:lint`, or `--fix` for the mechanical subset, which never assigns a tier.

**TODO marker grammar.** The status bracket carries status *and* delegation tier, tier last, both optional (a `## Parked` bullet may keep a bare tier, `- [T3] …`, the rank at parking time — re-check it on unpark):

| Marker | Meaning |
|---|---|
| `- [ ]` | open, unranked — dispatched at the `T3` default |
| `- [T4]` | open, tier 4 |
| `- [wip T2]` | in progress, tier 2 |
| `- [verify T3]` | implemented, verification not yet run + recorded |
| `- ✅` | done — lives in `## Done` only |

A `[wip …]` item carries the dispatched agent's id as `<!-- agent:a7a12a… -->`, invisible when rendered, so a long run can re-message the agent that holds the context. The canonical parser is `TASK_RE` in [`~/python-tui-lib/tuilib/todo_format.py`](python-tui-lib/tuilib/todo_format.py); consumers import it, and `todo-lint.py` enforces the grammar.

---

## Delegation

**Rank every task 0–5 by how much *thinking* it needs, then dispatch to that tier.** Everything at the top tier burns the weekly limit; everything at the bottom produces confident garbage.

| Tier | Kind of work | Agent | Model |
|---|---|---|---|
| **T0** | Mechanical lookup. Grep, find, count, list, "which file defines X". No judgment. Read-only — the agent has no `Write`/`Edit`. | `t0-lookup` | Haiku |
| **T1** | Mechanical edit with a known recipe. Rename, version bump, apply an already-diagnosed fix, boilerplate from a template. | `t1-sonnet-med` | Sonnet @ medium |
| **T2** | Bounded implementation. One file or module, clear spec, judgment about *how* but not *what*. | `t2-sonnet-high` | Sonnet @ high |
| **T3** | Multi-file implementation against a settled plan. The plan is the contract; the design is decided. **Default for unranked items.** | `t3-opus-med` | Opus @ medium |
| **T4** | Design *and* implementation. Non-obvious architecture, cross-cutting change, debugging an unknown root cause — anywhere a wrong turn is expensive. | `t4-opus-high` | Opus @ high |
| **T5** | **Do it yourself, inline.** No subagent. | — | — |

Models are family aliases, not versions: the agent definitions in [`~/.config/claude/will/agents/`](.config/claude/will/agents/) are the source of truth.

**T5 is not a fallback, it's a category.** It means: judgment calls the user cares about; work that depends on the whole session's history; decisions about the plan itself; final integration and review; and anything cheaper to finish than to brief.

**Ranking is itself T5 — always, at any scale.** Assigning tiers is never delegated, even for 200 items across 20 repos: the classifier is the control plane, so a mis-rank misroutes everything downstream; ranking needs what only the session knows (what the user cares about now, what is in flight, what escalated); and delegating "how much thinking does this need" presumes the answer.

**Weigh spawn cost against doing it inline.** A subagent costs a written brief plus a cold read. Don't dispatch what you could finish in about 3 tool calls, and absorb a T0 or T1 item that sits beside your current work.

**Reuse live agents — this does not happen by default.** Before spawning, check the `<!-- agent:… -->` stamps on `[wip …]` items and this session's agents; if one holds the context, `SendMessage` it. A second agent for the same subsystem re-pays for every file the first one read.

**Escalation is expected, not a failure.** Tier agents report `ESCALATE:` rather than guess past their remit; re-dispatch a tier up, without arguing it down or quietly finishing inline.

**Any orchestrating model ranks.** Not only Fable (Will, 2026‑10‑16: "other models are now quite capable").

**Rank honestly, in both directions.** Over-ranking is expensive; under-ranking is dangerous, because a mis-ranked T1 confidently makes a plausible wrong edit. When torn, take the higher tier, and state the rank with a one-line reason so a bad call shows at once.

---

## Behaviour

**Automate; minimize manual steps.** If something can be done programmatically, do it — don't ask the user to do it manually. When a manual step is truly unavoidable (e.g., creating an initial API key or OAuth credential in a web console), reduce it to a single, clearly documented ask and automate everything downstream from that one input. Never ask for two manual steps when one would suffice.

**Everything must be reproducible.** Every artifact — infrastructure, config, scripts, secrets structure, deployment pipeline — must be recreatable from the repository. After a catastrophic loss (accidental deletion, account compromise, total hardware failure), the entire stack must be rebuildable from code + a handful of secrets. If something was set up manually with no corresponding script or Terraform resource, it's a liability. IaC for infra, scripts for setup, SSM for secrets structure (values sourced separately), config-as-code for everything else.

**Abort early.** If you can tell a command or operation is going to fail (wrong region, missing prereq, bad config), don't wait for it to finish — kill it immediately and fix the problem. Wasting minutes watching a predictable failure scroll by is worse than Ctrl-C and a quick correction.

**Don't wait; monitor and report.** When waiting for remote operations (deploys, Terraform applies, instance boots, cert provisioning), don't block with `sleep`. Instead, check progress periodically and report status to the user. Use `run_in_background` for long-running commands and check output files. Keep working on other tasks in parallel when possible.

**Fix forward, not in place.** SSH into the broken instance and test your fix directly on the live box — iterating against real state is 100× faster feedback than cycling a replacement. Once validated, land the fix in the source: `deploy.sh`, `user-data.sh`, `Caddyfile.tpl`, or whatever script owns that configuration. The live box is the test bench; the scripts are the source of truth. Cycle or redeploy afterward to confirm the fix flows through cleanly end-to-end. **But "fix" doesn't always mean code** — if the problem is stale data or a legacy artifact that won't recur, clean it up and move on. Don't add defensive code for one-off issues.

**Keep docs current in the same turn.** When the user clarifies something, or asks for clarification that reveals a gap or inaccuracy in a document (plan, CLAUDE.md, docs), update that document in the same turn. Verbal acknowledgement is not enough. Likewise, when you change what a shared script, hook or timer does, update every document that describes it (`~/README.md`, `~/CLAUDE.md`, the script's own header) in the same commit; on 2026‑11‑22 the Codex-release rule landed in `disk-hygiene.sh` with neither README nor CLAUDE.md mentioning it until Will asked.

**Renaming and large refactors are welcome.** The only constraint is nothing breaks — update all call sites, imports, and references in the same commit.

**Every anomaly has a concrete cause.** Don't cite "transient glitch", "network blip", or "race condition" without proof of the specific interleaving. Investigate until you have a reproducible explanation or a clear statement of what evidence is missing.

**Don't guess — explain the gap.** A wrong answer is 3× worse than "I don't know." When you don't have an answer, say so and explain what information is missing or what you'd need to check.

**Public pages are available to an agent acting for Will.** If a person can open a page in an ordinary browser without logging in, an agent may fetch it on Will's behalf, scraping as required. Try the polite official route first (an API, a mirror, a database such as the Council of State's), then the site itself. The duty is not to abuse the server: rate-limit and back off (see the self-rate-limiting rule), fetch only what the task needs, keep what you fetched, and never crawl wholesale. Public pages only: never anything behind a login, a paywall or someone else's credentials (Will, 2026‑11‑12: "any page that is available publicly should also be available to an agent on a user's behalf. it's public. period. just don't abuse their servers").

**Wait on signals, never on guessed delays.** Never use a fixed sleep or pause to decide that something is ready: a page loaded, a script ran, an animation or sound finished, a process started, a file appeared. Wait for the event that says so: a load or `ended` event, a ready flag the code sets (`data-ready`, a log line, a pipe or FIFO write), a CDP event such as `Page.loadEventFired`, a `MutationObserver`, `requestAnimationFrame` for "layout has run", or a child's `exit` event. Where no event exists, add one to the code under test. A deadline is fine as a failure guard (fail loudly when it passes); it must never be the success path. Delays that are the point are fine: debounces, rate limiting, retry backoff, deliberate gaps between sounds. A 900&nbsp;ms "page has loaded" pause in a layout check passed or failed depending on machine load (Will, 2026‑11‑11: "we haven't used timings since the pc xt turbo switch in the 80s").

**Debugging limit.** Cap hypothesis exploration at 3 attempts before summarising findings and asking the user for direction.

**Regression guard.** When the user reports a bug, propose a test that would catch it and include it in the same commit as the fix. Never regress on the same problem twice.

**Worktree-based feature workflow.** For non-trivial work, start a git worktree per feature so dev ports and generated files don't collide between in-flight tasks. Each project should have `task feature-start NAME=<slug>` / `task feature-finish`. **This goes double for investigations** — measurements, spikes, probes, "what happens if…" experiments belong on a **throwaway-able branch in its own worktree**, never on `main`'s working copy: an investigation often concludes "DEFER / nothing to build", so a dead-end stays disposable (`git worktree remove` + `git branch -D`), and on a hot shared tree (concurrent agents leaving files dirty mid-edit) the separate worktree gives a clean checkout and clean commits with no surgical foreign-hunk staging. Keep only the durable artifacts (the measurement script, the recorded verdict) by merging them back; throw the rest away. If the worktree lacks a built toolchain, reach the main checkout's via an env override rather than rebuilding.

---

## Commits & Git

**Commit at natural checkpoints.** Commit, merge, and push without asking at logical stopping points — don't gate routine git operations on user approval. The safety protocol for destructive operations (force-push, reset --hard, branch deletion) still applies.

**Stage `.claude/settings.json` with related changes.** When settings.json changes (new hook, updated command), stage it alongside the code or docs it accompanies — never let it drift out of sync with the commit that motivated the change.

---

## Commands & Tooling

**Use `task <name>` over raw commands.** Check `Taskfile.yml` first. Only fall back to raw commands when no task entry covers it.

**Every Docker image and long-running container is listed in [`python-tui-lib/docs/container-registry.md`](python-tui-lib/docs/container-registry.md).** Add an entry, pointing at its tracked Dockerfile or compose file, in the same commit that creates the image. Label containers with `org.wbniv.project`/`purpose`/`source` so `docker ps` traces back to an entry. Record a container in the registry's removal log, with how to recreate its work, before removing it (Will, 2026‑11‑12: "is there a central repository/catalogue/listing of these containers? there needs to be").

**Every Claude Code hook is listed in [`python-tui-lib/docs/hook-registry.md`](python-tui-lib/docs/hook-registry.md).** Add its row in the same commit that wires it; `task claude:hooks` fails on a wired hook without one.

**python-tui-lib is the shared script and hook library.** Reference scripts and hooks via `../python-tui-lib/` — never copy them into a project. One fix → one place → all projects stay consistent. Wire hooks directly (`bash $HOME/python-tui-lib/hooks/<name>.sh`); there is no checksum/verifier indirection.

**All shell scripts handle `-h`/`--help`.** Show usage and exit 0. Never let `-h` reach argument parsing, validators, or AWS calls.

**Encode failed deps in the Taskfile immediately.** When a step fails because a dependency wasn't rebuilt, add a `deps:` entry to the failing task right then — don't work around it or document it as a manual step.

**Batch jobs that expect crashes run with core dumps off.** Cap memory too. Fuzzing, census and replay loops abort by design, and each core dump lands in root-owned `/var/lib/systemd/coredump` (1 GB in 20 minutes filled the disk on 2026‑09‑29). Use `ulimit -c 0` and `ulimit -v 2000000`, or `--ulimit core=0` and `--memory` for containers, on every compiler-bug probe: uncapped `llc` probes reached 4.5 GB each on 2026‑09‑30 and the OOM killer took the desktop with them. The hourly `disk-hygiene.timer` is the safety net; what it removes, and the root-only caps, are in [`~/README.md` §5](README.md#5-root-level-disk-settings-not-stored-in-files).

**`git apply` does nothing inside a subdirectory of another repo.** Under `~` or a project's gitignored `build/`, patch paths resolve against the outer repo, and it exits 0 having changed nothing (57 "applied" patches, 2026‑10‑01). Run `git init -q` in the scratch tree first, and prove each patch landed.

**GitHub Actions is no longer used.** Will, 2026‑11‑22: "we're not using Github actions anymore."

---

## Memory & Docs

**This file and its rule files are the right medium for cross-project conventions**, not auto-memories, which load only in the directory that wrote them (see [claude-code.md](rules/harness/claude-code.md)).

Patterns that appear in 3+ project memories or CLAUDE.md files belong here instead.
