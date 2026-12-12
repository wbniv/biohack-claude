---
paths:
  - "**/*.md"
  - "**/*.mmd"
  - "**/*.mermaid"
---
# Language: Mermaid

Rules that mean nothing outside Mermaid.

**Mermaid line breaks.** Use `<br/>` not `\n` for line breaks in node and edge labels.

**Quote Mermaid labels that contain `@`.** Mermaid 11 parses `@` as node metadata, so `T[x<br/>@include y]` fails ("Parse error … got 'LINK_ID'") and `md-to-html.sh` falls back to a plain code block. Write `T["x<br/>@include y"]`. The renderer prints a `Warning: mermaid.ink render failed` line when this happens: read the full `task md` output, not just its last line (2026‑10‑16).
