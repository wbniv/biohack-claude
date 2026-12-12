---
paths:
  - "**/*.awk"
  - "**/*.sh"
  - "**/Taskfile.yml"
  - "**/Taskfile.yaml"
---
# Language: awk

Rules that mean nothing outside awk.

**Parenthesize `>` inside awk `print`.** There `>` is output redirection: `print "label:", x > 0 ? a : b` silently writes to a file named `0` in the working directory. Write `print "label:", ((x > 0) ? a : b)`; the same goes for `<` and `>>`.
