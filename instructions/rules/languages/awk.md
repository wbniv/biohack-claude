---
paths:
  - "**/*.awk"
  - "**/*.sh"
  - "**/Taskfile.yml"
  - "**/Taskfile.yaml"
---
# Language: awk

Rules that mean nothing outside awk. Loaded when an awk program, shell script or Taskfile under the working directory is read or written; awk mostly runs inside ad-hoc commands, so the `convention-pointer.sh` hook names this file when it sees a `print` with a bare `>`.

**Parenthesize `>` inside awk `print`.** There `>` is output redirection: `print "label:", x > 0 ? a : b` silently writes to a file named `0` in the working directory (found in the biohack.net repo root, 2026‑08‑03). Write `print "label:", ((x > 0) ? a : b)`; the same goes for `<` and `>>`.