# Harness: Claude Code

Workarounds for how Claude Code and its chat renderer behave today. Each entry says when it was seen and how to re-check it. Delete an entry when its re-check passes.

**`find` in a Claude Code shell is a bfs shim, not GNU find.** The Bash tool's `find` function runs the bundled bfs, while child scripts get `/usr/bin/find`. bfs rejects GNU relative dates (`-newermt '-24 hours'` → `Invalid timestamp`); with stderr hidden, a "modified recently" guard then matches nothing and everything looks stale, which deleted three kept `/tmp` directories on 2026‑10‑31. Call `/usr/bin/find` or pass an ISO timestamp (`-newermt "$(date -d '-24 hours' +%FT%T)"`), and never put a destructive `rm` in the same command as the selection that feeds it.
- Observed: 2026‑10‑31; still true 2026‑12‑11 (Claude Code 2.1.345).
- Re-check: in the Bash tool, `type -t find` prints `function`. When it prints `file`, delete this entry.

**The chat renderer does not autolink.** It does not auto-linkify naked URLs, and it renders `<https://…>` as **literal angle-bracket text** (especially inside tables) — confirmed by a rendered screenshot. This is why [output.md](../aesthetics/output.md) asks for `[label](url)`. <!-- md-linkcheck:disable-line -->
- Observed: on record by 2026‑07‑19.
- Re-check: Will looks at a reply holding a bare URL and an angle-bracket autolink. When both render as links, delete this entry; the `[label](url)` rule in output.md stays, because it is a preference.

**Fable is never a subagent.** `~/python-tui-lib/hooks/no-fable-subagent.sh` hard-denies it on `PreToolUse[Agent]`. T5 means do it yourself, not dispatch a Fable agent.
- Observed: since 2026‑07‑26 (`56e7c7f` added the hook); still wired 2026‑12‑11.
- Re-check: `jq -r '.hooks.PreToolUse[].hooks[].command' ~/.config/claude/will/settings.json | grep no-fable-subagent` prints a line. When the hook is gone, delete this entry.

**Auto-memories are siloed per working directory.** `~/.config/claude/will/projects/-home-will/memory/` loads only when the working directory is exactly `~`; a session in `~/python-tui-lib` gets that project's memory and not this one. So a convention that must reach every project goes in `~/CLAUDE.md` or a rule file, never a memory.
- Observed: on record by 2026‑11‑22 (the token-diet plan); still true 2026‑12‑11 (Claude Code 2.1.345).
- Re-check: start a session in `~/python-tui-lib` and look for `-home-will/memory/MEMORY.md` in its loaded context. When it loads there, delete this entry.
