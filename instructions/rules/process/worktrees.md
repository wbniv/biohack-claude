---
paths:
  - "**/.worktrees/**"
---
# Process: worktrees and scratch

Where worktrees and scratch files live, and when they leave. Loaded when a file under a `.worktrees/` directory is read or written; `convention-pointer.sh` names this file on `git worktree add`. The two-line core is in `~/CLAUDE.md`. The census and its classifier are in [the litter-census plan](../../../../../python-tui-lib/docs/plans/2026-12-12-litter-census.md).

**Worktree-based feature workflow.** For non-trivial work, start a git worktree per feature so dev ports and generated files don't collide between in-flight tasks. Each project should have `task feature-start NAME=<slug>` / `task feature-finish`. **This goes double for investigations** — measurements, spikes, probes, "what happens if…" experiments belong on a **throwaway-able branch in its own worktree**, never on `main`'s working copy: an investigation often concludes "DEFER / nothing to build", so a dead-end stays disposable (`git worktree remove` + `git branch -D`), and on a hot shared tree (concurrent agents leaving files dirty mid-edit) the separate worktree gives a clean checkout and clean commits with no surgical foreign-hunk staging. Keep only the durable artifacts (the measurement script, the recorded verdict) by merging them back; throw the rest away. If the worktree lacks a built toolchain, reach the main checkout's via an env override rather than rebuilding.

**Worktrees live in `<repo>/.worktrees/<slug>`.** Never beside the repo in `~`, and never in `/tmp`. `.worktrees/` is in the global git ignore (`~/.config/git/ignore`), so no repo needs its own line. `systemd-tmpfiles` deletes `/tmp` files older than 10 days one at a time, so a worktree there turns into a broken checkout and then a dangling record. All 11 dangling records in the 2026‑12‑12 census were `/tmp` worktrees.

**Scratch lives in `~/tmp/<slug>` or the session scratchpad.** Anything worth keeping goes in a repo, never in `/tmp` or `~/tmp`. `disk-hygiene.sh` ages `~/tmp` at 14 days, and tmpfiles ages `/tmp` at 10.

**Remove what you made when the work lands.** Run `git worktree remove .worktrees/<slug>`, then `git branch -d <branch>` once it is merged, and delete your scratch directories. Work you leave behind shows in `task litter`. `disk-hygiene.sh` removes a worktree on its own once it is clean, on a remote and idle: 3 days when merged or detached, 14 days when pushed but unmerged (the branch is kept). It never passes `--force`, and it logs each removal's HEAD SHA to `~/.local/state/disk-hygiene/litter.log`, so `git worktree add <path> <sha>` brings a tree back.

**A fork's branch trees stay until upstream merges the PR.** Worktrees in a repo with an `upstream` remote, or an `origin` whose owner is not in [`github-owners.txt`](../../../../../python-tui-lib/config/github-owners.txt) (`wbniv` and Will's organisations), are protected. Age alone never makes them deletable, and neither does a PR closed without merging. Only a positive link to a merged PR does (Will, 2026‑10‑01).
