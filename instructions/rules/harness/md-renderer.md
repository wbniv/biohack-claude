---
paths:
  - "**/*.md"
---
# Harness: our Markdown renderer

The `task md` preview workflow, and workarounds for bugs in our own renderer, each with the TODO that fixes it. Each entry says when it was seen and how to re-check it. Delete an entry when its re-check passes.

**`md` workflow.** After writing or editing any `.md` file, run `task md -- {filename}` to preview in the browser. Never run it on non-`.md` files. The PostToolUse hook handles this automatically in projects that have it wired; do it manually otherwise.
- Observed: 2026‑12‑11, the PostToolUse hook `~/python-tui-lib/hooks/md-preview.sh` is wired in the user settings, so it runs in every project.
- Re-check: `jq -r '.hooks.PostToolUse[].hooks[].command' ~/.config/claude/will/settings.json | grep md-preview` prints a line. While it does, the hook previews for you; when it does not, run `task md` yourself.
