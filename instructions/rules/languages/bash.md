---
paths:
  - "**/*.sh"
  - "**/*.bash"
  - "**/.bashrc"
  - "**/.bash_profile"
  - "**/Taskfile.yml"
  - "**/Taskfile.yaml"
---
# Language: Bash

Rules that mean nothing outside Bash. Loaded when a shell script or Taskfile under the working directory is read or written; for an ad-hoc command, the `convention-pointer.sh` hook names this file when it sees one of these gotchas.

**`set -euo pipefail`** at the top of every `.sh` script and every `bash -c '...'` block. No exceptions on new code.

**Guard no-match exits in command substitutions.** `grep`, `find`, and similar tools exit 1 when they find nothing. Inside `var=$(grep ...)`, that propagates through `set -e` and silently aborts the script with no stderr output. Append `|| true` to the pipeline: `var=$(grep ... | sed ... || true)`.

**Never `|| true` a `while read` loop condition.** At EOF `read` fails, `|| true` keeps the loop going, and it spins forever on an empty line (`sync-from-claude.sh` burned a core for 50+ minutes and broke `task sync`). `|| true` guards command substitutions, not loop conditions. For a last line without a newline, write `while IFS= read -r line || [[ -n "$line" ]]; do`.

**Capture `$?` into a variable before any other expansion.** Every command substitution resets it, so `out=$(llc …); echo "$(basename $L) rc=$?"` prints basename's 0, never llc's status; on 2026‑09‑30 that turned a real abort into "could not reproduce". Write `out=$(llc …); rc=$?`, and check the exit code, not a grep for `error`: a release build aborts with only a stack dump.

**LIFO cleanup stack.** When composing shell scripts that each register EXIT handlers, use `push_cleanup` from `cleanup-stack.sh` rather than raw `trap '...' EXIT` — bash has one EXIT trap slot and raw calls silently clobber each other.
