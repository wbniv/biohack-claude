# Home — Shared Development Guide

This file cascades into every project under `~/`. Project-specific `CLAUDE.md` files extend or override it.

---

## Rule files

Rules that are not core live in [`~/.config/claude/will/rules/`](rules/), which Claude Code loads
in every project: files without `paths:` at launch, the rest when a matching file under the working directory is read
or written. Add a new aesthetic, single-language, domain, process or harness rule to its file, not here.

- **Aesthetics**, how output looks: [output](rules/aesthetics/output.md) (always),
  [documents](rules/aesthetics/documents.md) (docs). Codex reads both too, through
  [`AGENTS.md`](AGENTS.md), so they hold every aesthetic rule for either agent.
- **Languages**, rules that mean nothing outside one language: [bash](rules/languages/bash.md),
  [awk](rules/languages/awk.md), [markdown](rules/languages/markdown.md),
  [mermaid](rules/languages/mermaid.md).
- **Domains**, rules for one kind of work: [infrastructure](rules/domains/infrastructure.md)
  (Terraform, AWS, deploy scripts, fixing live boxes), [upstream](rules/domains/upstream.md)
  (contributions to other people's projects), [containers](rules/domains/containers.md) (the
  container registry), [probing](rules/domains/probing.md) (crash-expecting batch loops, patch
  scratch trees).
- **Process**, how one kind of work is run: [todo](rules/process/todo.md) (`TODO.md` grammar,
  Done lines, `[verify]` items, plan verification), [plans](rules/process/plans.md) (mockups and
  diagrams), [delegation](rules/process/delegation.md) (tiers and dispatch).
- **Harness**, workarounds for how a tool behaves today, each with a re-check:
  [Claude Code](rules/harness/claude-code.md) (always),
  [md renderer](rules/harness/md-renderer.md) (also the `task md` workflow),
  [Stitch](rules/harness/stitch.md) (always).

A path-scoped file does not load for files outside the working directory, before a new file's first write, or for
a Bash command or an Agent call: read it directly then. The `convention-pointer.sh` hook names the file for the
commands it knows (Terraform, AWS, upstream git, Docker, probe loops, the bash and awk gotchas) and for the first
Agent call. `task claude:loads -- DIR` lists what loads
in a directory, and why.

---

## Workflow

**Plan-first.** Before any non-trivial implementation, write `docs/plans/YYYY-MM-DD-<topic>.md` and add a `TODO.md` entry. The plan is the contract; code follows it. What a plan contains is in [plans.md](rules/process/plans.md), and `TODO.md` conventions in [todo.md](rules/process/todo.md). Scaffold both with `bash ~/python-tui-lib/scripts/todo-init.sh --plan "<topic>"`.

**When suggesting next steps**, pull from the project's `TODO.md` rather than prompting open-ended.

**Only commit your work.** Other agents and people work the same trees. Stage only the files you changed and check `git diff --cached` before committing. When someone else's change is already staged, commit with `git commit --only <your files>`: a bare `git commit` swept a foreign `.history/SKILL.md` into two commits on 2026‑10‑31. `--only` takes each named file's whole working copy, so when someone else has unstaged hunks in a file you changed, stage `HEAD` plus your hunks alone (`git add -p` is interactive): snapshot the file before your first edit, apply `diff -u <snapshot> <file>` with `patch` to a copy of `git show HEAD:<file>` (or redo your edit in that copy when the patch's context holds their lines), then run `git update-index --cacheinfo <mode>,$(git hash-object -w <copy>),<file>`. Confirm `git diff --cached` shows only your hunks and `git diff` only theirs, and test the staged version (2026‑11‑22, `disk-hygiene.sh`).

**When nobody is left, the leftovers are yours.** Work is abandoned when no running Claude or Codex process has its working directory in the repo (`readlink /proc/<pid>/cwd`), no `ListAgents` session names it, no `[wip …]` item carries a live agent stamp, and no leftover file changed in the last day. Then commit what is worth keeping, one commit per piece of work, saying it was left behind and by whom; delete what is regenerable or already on a remote (build output, caches, worktrees whose commits are pushed); report both lists. Commit before deleting, and commit when unsure. Never delete uncommitted source or unpushed commits, and keep upstream branch trees until their PR merges (Will, 2026‑11‑22: "take responsibility and clean up and commit what's needed and delete what needs to go").

---

## Delegation

**Rank every task 0–5 by how much *thinking* it needs, then dispatch to that tier;** T5 means do it yourself, inline. Ranking is itself T5 and never delegated. The tiers, their agents and the dispatch rules are in [delegation.md](rules/process/delegation.md): read it before the first Agent call (`convention-pointer.sh` names it then).

---

## Behaviour

**Automate; minimize manual steps.** If something can be done programmatically, do it — don't ask the user to do it manually. When a manual step is truly unavoidable (e.g., creating an initial API key or OAuth credential in a web console), reduce it to a single, clearly documented ask and automate everything downstream from that one input. Never ask for two manual steps when one would suffice.

**Everything must be reproducible.** Every artifact — infrastructure, config, scripts, secrets structure, deployment pipeline — must be recreatable from the repository. After a catastrophic loss (accidental deletion, account compromise, total hardware failure), the entire stack must be rebuildable from code + a handful of secrets. If something was set up manually with no corresponding script or Terraform resource, it's a liability. IaC for infra, scripts for setup, SSM for secrets structure (values sourced separately), config-as-code for everything else.

**Abort early.** If you can tell a command or operation is going to fail (wrong region, missing prereq, bad config), don't wait for it to finish — kill it immediately and fix the problem. Wasting minutes watching a predictable failure scroll by is worse than Ctrl-C and a quick correction.

**Don't wait; monitor and report.** When waiting for remote operations (deploys, Terraform applies, instance boots, cert provisioning), don't block with `sleep`. Instead, check progress periodically and report status to the user. Use `run_in_background` for long-running commands and check output files. Keep working on other tasks in parallel when possible.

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

**Every Claude Code hook is listed in [`python-tui-lib/docs/hook-registry.md`](python-tui-lib/docs/hook-registry.md).** Add its row in the same commit that wires it; `task claude:hooks` fails on a wired hook without one.

**python-tui-lib is the shared script and hook library.** Reference scripts and hooks via `../python-tui-lib/` — never copy them into a project. One fix → one place → all projects stay consistent. Wire hooks directly (`bash $HOME/python-tui-lib/hooks/<name>.sh`); there is no checksum/verifier indirection.

**All shell scripts handle `-h`/`--help`.** Show usage and exit 0. Never let `-h` reach argument parsing, validators, or AWS calls.

**Encode failed deps in the Taskfile immediately.** When a step fails because a dependency wasn't rebuilt, add a `deps:` entry to the failing task right then — don't work around it or document it as a manual step.

**GitHub Actions is no longer used.** Will, 2026‑11‑22: "we're not using Github actions anymore."

---

## Memory & Docs

**This file and its rule files are the right medium for cross-project conventions**, not auto-memories, which load only in the directory that wrote them (see [claude-code.md](rules/harness/claude-code.md)).

Patterns that appear in 3+ project memories or CLAUDE.md files belong here instead.
