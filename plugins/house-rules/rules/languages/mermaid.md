---
paths:
  - "**/*.md"
  - "**/*.mmd"
  - "**/*.mermaid"
---
# Language: Mermaid

Rules that mean nothing outside Mermaid.

**Mermaid line breaks.** Use `<br/>` not `\n` for line breaks in node and edge labels.

**Quote Mermaid labels that contain `@`.** Mermaid 11 parses `@` as node metadata, so `T[x<br/>@include y]` fails ("Parse error … got 'LINK_ID'") and the diagram does not render. Write `T["x<br/>@include y"]`.
