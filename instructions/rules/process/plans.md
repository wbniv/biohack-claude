---
paths:
  - "**/docs/plans/**"
  - "**/plans/**"
---
# Process: what a plan contains

Mockups and diagrams every plan carries. Loaded when a plan under the working directory is read or written; Plan-first itself is in `~/CLAUDE.md`.

**Plans need mockups.** Any change with a visible surface — UI, a rendered page, a CLI's on-screen output, a TUI pane, a generated document — carries mockups in the plan's **co-named bundle directory**: `docs/plans/2026-07-27-topic.md` alongside `docs/plans/2026-07-27-topic/`. `md-to-html.sh` renders that directory as an asset panel at the bottom of the page and embeds each self-contained `.html` as a **live sandboxed iframe**, so a reviewer sees the mockup running rather than reading a description of it. Rules: inline CSS/JS only (external and relative refs are not inlined and come out blank), design to a **1440×900** logical canvas, ship a same-basename `.png` beside each `.html`, stay under 512 KB per file and 8 MB per bundle. Reference them in the body as linked thumbnails — `[![alt](../../../../../topic/screen.png)](topic/screen.html)` — and show the real states (empty, loaded, error, narrow), not just the happy path. Start from [`templates/todo/mockup.html`](../../../../../python-tui-lib/templates/todo/mockup.html). If the change genuinely has no visible surface, say so in one line and drop the section.

**Plans need diagrams, too.** Every plan whose change connects more than one part carries Mermaid diagrams of the mechanism, not only prose: a **flow** from entry point to outcome, a **sequence** when order or timing matters, a **state diagram** when something has modes, and for a command-driven workflow the commands or actions each step produces. Put each beside the text it explains, then open the rendered page and confirm every one drew: `md-to-html.sh` falls back to a plain code block and prints `Warning: mermaid.ink render failed` when one does not (line-break and `@` rules are in [mermaid.md](../languages/mermaid.md)). A plan missing its mockups or its diagrams is not ready for review (Will, 2026‑10‑17: "plans need mockups and diagrams").
