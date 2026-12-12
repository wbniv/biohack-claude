# house-rules

Will's house style for Claude Code, as rule files Claude loads in every project:

| File | Loads | Covers |
|---|---|---|
| `aesthetics/output.md` | every session | 24-hour times, ISO dates, clickable links, linked named entities, baht amounts, foreign-word italics, copy-ready text, terminal colour |
| `aesthetics/documents.md` | when a document is read or written | no-break spaces in atomic tokens, italics, print layout, maps, bilingual forms, blue-ink forms, dated agendas, QR codes, to-do lists |
| `languages/bash.md` | shell scripts, Taskfiles | `set -euo pipefail`, no-match exits, `while read`, capturing `$?` |
| `languages/awk.md` | awk, shell scripts, Taskfiles | `>` inside `print` |
| `languages/markdown.md` | Markdown files | list continuation |
| `languages/mermaid.md` | Markdown and Mermaid files | `<br/>` line breaks, quoting `@` |

## Install

```
/plugin marketplace add wbniv/biohack-claude
/plugin install house-rules@biohack-claude
/install-house-rules
```

The installer copies the files into `${CLAUDE_CONFIG_DIR:-~/.claude}/rules/house-rules/`
and removes itself. A Claude Code plugin cannot carry rules, so the files are copied
rather than loaded from the plugin.

- **Edit freely.** They are yours once installed.
- **Update** by installing the plugin again and re-running `/install-house-rules`: a file
  that differs from the new version is kept as `<name>.bak.<UTC time>` before it is replaced.
- **Uninstall** by deleting `rules/house-rules/`.

## Where they come from

`rules/` is generated from Will's live rule files by
`python-tui-lib/scripts/bundle-house-rules.py` (`task bundle-rules`). The bundler drops
what only makes sense on his machine (local scripts and hooks, dated anecdotes, his
name) and refuses to write if any of it survives. Do not edit `rules/` here: edit the
live file and re-run the bundler.

The unscrubbed originals, with the rest of the setup (`CLAUDE.md`, domain and harness
rules), are in [`instructions/`](../../instructions/) for reference.
