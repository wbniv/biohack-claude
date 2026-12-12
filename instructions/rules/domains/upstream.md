---
paths:
  - "**/*.patch"
  - "**/CONTRIBUTING*"
  - "**/PULL_REQUEST_TEMPLATE*"
  - "**/.github/PULL_REQUEST_TEMPLATE/**"
---

# Domain: upstream contributions

Work sent to someone else's project: patches, pull requests, commits in a fork. Loaded when a contribution file (a patch, CONTRIBUTING, a PR template) is read or written; for `git format-patch`, `git send-email`, `gh pr create`, `git push upstream`, and `git commit` or `git push` in a fork, the `convention-pointer.sh` hook names this file.

**Upstream work is shaped for the reviewer.** In any upstream contribution, one of the biggest goals is to make the work as easy as possible to review, approve and merge. Every structural choice serves that:
- **Small series:** one concern per commit, each building and passing on its own, with its test in the same commit. Never send one monolithic patch.
- **Sequence, don't carry:** if a fix already has its own upstream PR, file that PR first and cite it. Don't carry a copy, so a stacked PR never shows another PR's diff and leaves no duplicate to reconcile.
- **Split incidental fixes out:** a bug fixed in passing becomes its own standalone PR, if it splits cleanly.
- **Build on in-flight work:** coordinate with in-flight upstream work and build on it, with credit, rather than competing with it.
- **State every effect:** say what each commit changes on every target, including "none".
- **No noise:** apply the project's formatter, remove history tags, and keep stray churn out.
- **Evidence:** a reviewer re-runs a short list of commands instead of trusting prose.
(Will, 2026‑10‑01: "one of the biggest goals is to make it as easy as possible for reviewers to review and approve and merge".)

**PRs cite the breaking commit.** When opening a PR that fixes a bug, find the commit that introduced it (`git log -S '<buggy snippet>'` or `git blame` the line) and quote the relevant hunk in the PR body, with the commit's hash + subject. **Link to the commit when the repo is public** — a GitHub `/commit/<sha>` link, or the host's equivalent (SourceForge, GitLab, …). It anchors the fix in history, shows you found the root cause rather than a symptom, and earns the maintainer's trust.
