---
paths:
  - "**/*.md"
  - "**/*.html"
  - "**/*.htm"
  - "**/*.css"
  - "**/*.svg"
  - "**/docs/**"
---
# Aesthetics: documents

How written and generated documents look: Markdown, HTML, PDF and print. Loaded when a matching file under the working directory is read or written.

## Typography

**Keep atomic tokens unbreakable across line wraps.** Bind with a no-break space (U+00A0) a number to its unit, every unit (`15 s`, `~1.0–1.6 kg`, `15 working days`, `5 h 30`), a currency code to its amount (`MYR 50`), a leading `→` to its word, and both sides of `⇄`; use a non-breaking hyphen (U+2011) in every ISO date and hyphenated ID (`2026‑12‑11`, `M‑3`, `INGEST‑4521`). Long `→` chains stay breakable; code, URLs and frontmatter are exempt. Table cells bite hardest. Apply it as you write: `md-nbsp-lint.sh` flags misses in each `.md` write, and `python3 ~/python-tui-lib/scripts/check-md-nbsp.py --fix FILE` repairs them.

**Italic is for short emphasis, never whole blocks.** Don't wrap a multi-line paragraph or status/log entry in `_…_` (or `*…*`). It's CommonMark-correct — the *entire* block renders italic — so when several such entries stack (roadmap increment logs, changelog notes), the page becomes an unreadable wall of slanted text that reads like the renderer "got stuck in italics." For a log/status entry, lead with a **bold** title and leave the body upright; reserve italic for a few words of genuine emphasis. (A whole-block `_…_` that spans a blank line silently breaks too, leaving a literal stray `_`.) Confirmed against `cmark`: this is authoring discipline, not a renderer bug to "fix."

**Unicode in markdown code blocks.** Emoji render at 2 cols, `⏱` at ~1.5 cols, box-drawing chars at 1 col in browser rendering. Count characters per line when drawing aligned boxes; use markdown tables for mixed-width icon grids.

## Layout and print

**Print output must never orphan a heading.** A heading stranded at the foot of a page with its content overleaf is a defect, not a typesetting quirk. `md-to-html.sh` now enforces this globally in its `@media print` block — headings carry `break-after: avoid`, paragraphs and list items get `orphans: 3; widows: 3`, and a heading immediately followed by a table or figure travels with it. Any *other* HTML/PDF generator you write needs the same rules; do not rediscover this per project. A table's header stays with its first rows, and after a rebuild look at every page boundary: CSS declarations alone are not proof.

**Keep each checkbox with its label.** No page or line break may separate them in a generated document.

**Print maps big.** Maps and diagrams get size priority in print: full text width, or a named landscape page (`@page x{size:letter landscape}` plus `page:x`) with the companion table beside them. Never fix a fit problem by shrinking the map; reclaim heading margins and caption or table font size first (Will, 2026‑08‑26: "STOP MAKING THE MAPS SO SMALL!!!!"). Generated SVGs need explicit `width` and `height` attributes, or `<object>` gets no intrinsic size in print and other content overlays it. Verify with a headless Chrome print and look at the actual page before calling it fixed.

**Screenshots in plan verification.** Use `<img src="plans/screenshots/name.png" width="700">` not `![]()` — full-size TUI screenshots (~1366px) are too wide, and `![]()` alt text breaks on brackets in some renderers.

**Bilingual forms run Thai | answer | English.** When a bilingual form asks the reader to provide information, put the Thai on the left, the space for answers in the middle and the English on the right. Apply it on every line: each question row, each fill-in label inside an answer (Thai label, line, English label), and each sign-off field (ชื่อ ____ Name). A tick box can keep a bilingual label, because the box itself is the answer (Will, 2026‑10‑17: "in general with a form where they need to provide info, i like to put the thai on the left, space for the answers in the middle, and english on the right").

**Fill forms in blue ink.** Entered information, PDF overlays and digital fields included, is blue, `#0057b8` where a colour is needed; the form's own text and rulings keep their colours.

**Thai–English pairs outside two columns.** Keep the pair on one line only when it fits; otherwise Thai goes on its own line and English on the next.

**Timelines are dated agendas.** Space the dates apart and group each date's tasks beneath it, with explicit times where known; undated or conditional work goes in its own group. Comparison and side-by-side process tables stay tables.

## QR codes

**Pair every URL with a QR code.** In a document, every URL gets a QR code beside its link, and in a generated PDF the QR code and any map or route image tied to a URL are clickable link areas, not pictures (Will, 2026‑09‑19: "when providing URLs, also provide QR codes"; 2026‑09‑30: "are the qr codes clickable? they should be. (same for maps, why not?)"). In self-contained HTML, embed an inline base64 SVG from Python's `qrcode` package (`qrcode.image.svg.SvgPathImage`, no external service) as a 60 px floated `<img class="qr">` with a descriptive `alt`, inside the same `<a href>` as the link. In reportlab PDFs, draw it with `QrCodeWidget` and add `canvas.linkURL(url, rect)` over the QR and over each map image (`LinkedFlowable` in `~/docs/scripts/build-certified-passport-packets.py` does this, and its `merge()` keeps the `/Link` annotations), then check with pypdf that each page's `/Annots` holds those rectangles. In a chat reply, give the `[label](url)` link and offer a QR image file. Exception: a QR that encodes a counter-scanned booking code rather than a URL stays a plain image.

## To-do lists

**Strike through completed to-do items.** When you author a list or table of things to do — review fix-lists, action items (P0/P1/P2), checklists, plan verification steps — strike each element (`~~…~~`) as it's completed, ideally with a brief note on how/where it was resolved (commit, evidence). Keeps the list a live progress tracker instead of going stale; readers see done-vs-open at a glance. Mark status with Markdown checkboxes, `- [x]` done and `- [ ]` open, and keep any other explicit marker (`[wip T2]`, waiting).
