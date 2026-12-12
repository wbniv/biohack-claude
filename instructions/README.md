# instructions/ — Will's Claude Code instructions (reference only)

The shared development guide (`CLAUDE.md`) and the rule files that Will's Claude Code
sessions load, copied verbatim by `task sync`:

```
instructions/
├── CLAUDE.md          # ~/CLAUDE.md — cascades into every project under ~
└── rules/             # $CLAUDE_CONFIG_DIR/rules/
    ├── aesthetics/    # how output looks
    ├── languages/     # rules that mean nothing outside one language
    ├── domains/       # one kind of work (infrastructure, upstream contributions)
    └── harness/       # workarounds for how a tool behaves today, each with a re-check
```

**Claude Code does not load anything from this folder.** Rules load only from
`~/.claude/rules/` and a project's `.claude/rules/`. To adopt some of these, copy the
files into one of those, or install the portable part (aesthetics and languages,
with local tools and personal details removed) with the `house-rules` plugin:

```
/plugin install house-rules@biohack-claude
/install-house-rules
```

These files assume Will's machine: `~/python-tui-lib` hooks and scripts, a `task`-based
workflow, and his TODO conventions. Read them as one working setup, not a standard.

## Sync

`bash scripts/sync-from-claude.sh --only instructions` (or `task sync`) copies the live
files here. Files matched by `instructions/.shareignore` are skipped. Changes are not
auto-committed: review `git diff instructions/` and commit by hand.
