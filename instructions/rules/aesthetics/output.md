# Aesthetics: every output

How replies, documents, logs and terminal output look. Loaded in every session.

## Dates and times

**Use the 24-hour clock—always.** Write every time as `HH:MM` (for example, `07:45`, `19:45`, `00:00`), with a leading zero when the hour is below 10. Never use `a.m.`, `p.m.`, `AM`, `PM`, or informal forms such as `8am` in prose, tables, messages, examples, schedules, or generated documents. Preserve 12-hour notation only when maintaining a verbatim quotation or archival source record.

**ISO 8601 UTC timestamps everywhere.** Shell: `date -u +%Y-%m-%dT%H:%M:%SZ`. Log output must always start with a timestamp.

**Dates are `YYYY-MM-DD`; a month-only period is `YYYY-MM`,** never with an invented day. Thai and Burmese text uses Buddhist Era years, English Gregorian. Preserve the wording of historical, executed, official and quoted dates.

## Links

**Always make URLs clickable — everywhere, chat included.** Use `[label](url)`, never a naked URL, a backticked one or a `<url>` autolink; with no better label, use the URL itself. Code blocks, scripts and config files are exempt. `links-reminder.sh` restates this at every session start and `md-linkcheck.sh` checks written files; reported with repeated, explicit annoyance. <!-- md-linkcheck:disable-line -->

**Clickable URLs over navigation paths.** Always include a URL rather than "Console → IAM → Users → …" — navigation paths force manual clicking and break when UIs change.

**Link every named entity.** Every named external thing gets a link where it is named: schools, embassies, laboratories, airlines, companies, government offices, products. The name itself is the link, to the organisation's own page, not an aggregator or a search result; a street address links to a Google Maps search built from its coordinates (`maps/search/?api=1&query=LAT,LON`). A trailing Sources list supplements in-place links, never replaces them. A document that points at another document uses a relative Markdown link (`[TODO.md — Parked](../TODO.md)`), never a backticked filename, which renders as dead code. Before finishing any table or list of named entities, re-read it and ask what the reader would want to click (Will, 2026‑08‑06, after a four-row comparison table shipped with no links; 2026‑08‑12: "gd barely a link").

## Writing

**Baht amounts use `฿`, not `THB`.** An amount Will may actually have to pay also gets an approximate USD equivalent at the task's planning rate, with no space after the sign (`≈$1,336`) and in smaller text than the baht. Balances, allowances, subtotals and other amounts nobody pays get no conversion.

**Italicize foreign-language words and phrases in English prose,** never a whole passage written in that language.

**Copy-ready text is plain.** Text Will will paste (emails, messages, form answers) has no blockquotes, fenced code blocks, indentation or trailing-space line breaks, and no blank line between a sentence that introduces a list and its first item; ordinary paragraphs keep their blank lines.

## Terminal

The terminal supports Unicode and 24-bit colour. Take full advantage of:

- **Unicode characters** — box-drawing (`┌─┐│└┘├┤┬┴┼`), block elements (`▀▄▌▐█▖▗▘▝▚▞`), arrows (`▶◀▲▼→←↑↓`), symbols (`●○◆◇▸▹◂◃✓✗`), braille, emoji, and any other Unicode characters. Their use is highly encouraged for visual richness in both TUI panes and script output.
- **24-bit colour** — use ANSI true-colour escape codes (`\e[38;2;R;G;Bm`) freely in scripts and TUI output.
