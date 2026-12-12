| Date | Change |
|------|--------|
| [2026-07-19](https://github.com/wbniv/biohack-claude/commit/6e92039) | chore: repoint references after the ~/SRC → ~/ flattening |
| [2026-06-24](https://github.com/wbniv/biohack-claude/commit/b72b2f8) | feat(site-gen): rewrite /claude/ generator to emit claude.astro cards |
| [2026-06-24](https://github.com/wbniv/biohack-claude/commit/a9ca22c) | feat(statusline): publish the two-line status line as a marketplace plugin |
| [2026-05-23](https://github.com/wbniv/biohack-claude/commit/f2d7607) | feat(new-installer): add skill to scaffold one-shot self-removing installers |
| [2026-05-23](https://github.com/wbniv/biohack-claude/commit/90e9764) | feat(gnome): add install-gnome-usage one-shot installer plugin |
| [2026-05-23](https://github.com/wbniv/biohack-claude/commit/7ddf24d) | feat: add GNOME extensions section (claude-usage indicator) |
| [2026-05-23](https://github.com/wbniv/biohack-claude/commit/46b2fff) | feat: initial biohack-claude marketplace |

<!--history-meta v1
6e92039	author	Will Norris
6e92039	added	4
6e92039	deleted	0
6e92039	files	1
6e92039	body	~/SRC no longer exists — project working copies live directly at ~/<name>\nand the shared docs at ~/CLAUDE.md, ~/docs/ (free-services.md moved into\ndocs/). Every surviving ~/SRC path in this repo was therefore dead.\n\nFunctional (was broken at runtime):\n- personal-config/settings.json — 13 hook commands repointed from\n  $HOME/SRC/python-tui-lib/hooks/*.sh to $HOME/python-tui-lib/hooks/*.sh;\n  every referenced script verified present on disk. Also the open-design\n  permission rationale path.\n- Taskfile.yml — `task md` called {{.HOME}}/SRC/python-tui-lib/scripts/\n  md-to-html.sh (exit 127).\n- scripts/gen-biohack-skills-page.sh — BIOHACK_NET default ${HOME}/SRC/\n  biohack.net.\n- scripts/sync-from-claude.sh — globbed loader dirs as -home-will-SRC-*,\n  which no longer exist for flat checkouts. Now globs -home-will-* and\n  strips an optional leftover SRC- segment, so legacy and flat slugs land\n  in the same memories/projects/<name> dir.\n- plugins/claude-housekeeping/skills/.../scanner.py + SKILL.md + runbooks/\n  global-hooks-baseline.md — synced from the already-fixed installed copy\n  at ~/.claude/skills/claude-housekeeping (python-tui-lib rename root, the\n  ~/*/Taskfile.yml sweep skipping hidden dirs, the dropped SRC plugins leg,\n  and the missing-path remedy now rewriting the registry path instead of\n  suggesting an ~/SRC compat symlink). Source and installed copy are now\n  byte-identical.\n\nDocumentation / memories:\n- memories/global/home_src_layout.md replaced with the corrected memory:\n  the flattening completed 2026-07-19, the compat symlink is gone, and the\n  rule is to fix stale references rather than recreate an SRC path.\n- memories/** and the generated memory-visualization.md mirrors: paths\n  flattened, and prose that only read correctly with an SRC dir rewritten\n  ("sibling projects under ~/", "the homedir-level guidance", "promoting\n  to the shared homedir CLAUDE.md").\n- plans/README.md, plugins/statusline/README.md: layout references, plus a\n  dead github.com/wbniv/SRC link now pointing at wbniv/homedir.\n- README.md: link the canonical projects.json contract — the installed\n  claude-housekeeping SKILL.md dropped its copy of that link, which left\n  the repo with no discoverable reference to it.\n\nDated records under docs/plans/, docs/transcripts/, docs/investigations/\nand .history/ sidecars keep their ~/SRC paths on purpose — they describe\nthe state at the time.\n\nCo-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_015uDBhrHoJFYhNJkNLhve4E
b72b2f8	author	Will Norris
b72b2f8	added	1
b72b2f8	deleted	1
b72b2f8	files	1
b72b2f8	body	The old gen-biohack-skills-page.sh wrote a standalone, unstyled index.html to a\ndead path. The live /claude/ page is the hand-authored src/pages/claude.astro in\nthe biohack.net repo, so that output was never used. Rewrite the generator to\nupdate only the plugin-card sections of the real page, between\n@generated:plugin-cards markers — leaving styles, header, featured card, and\nfooter hand-authored.\n\n- Local, non-featured plugins only (vendored/external excluded); read\n  description/category/featured from each plugin.json.\n- Source link → skills/<name>/SKILL.md when present, else the plugin tree\n  (reproduces every current card link).\n- Card order preserved from the existing page (curated); new plugins appended.\n- Mark install-gnome-usage featured so the generator leaves it to the\n  hand-authored featured card; fold the live new-installer + statusline card\n  copy back into plugin.json so regeneration reproduces the page exactly, and\n  regen marketplace.json to match.\n- publish-site task drops the stale markdown preview; README mention updated.\n\nIdempotent: re-running reports "already up to date".\n\nCo-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_01SishYPqHvuMnHP3JAGdUxQ
a9ca22c	author	Will Norris
a9ca22c	added	6
a9ca22c	deleted	0
a9ca22c	files	1
a9ca22c	body	Ship ~/.local/bin/claude-status (account · model · effort · cwd/branch on\nline 1; context, 5h/7d rate-limit bars, reset countdown, cost on line 2) as\na `statusline` plugin so it can be installed from the biohack-claude\nmarketplace.\n\nA plugin can't set the user-scoped `statusLine` key itself, so a one-shot\n/install-statusline command does it: copies the script to the stable\n~/.local/bin/claude-status (the plugin dir is versioned and changes on every\nupdate), patches ~/.claude/settings.json with an absolute path via jq after\nbacking it up, verifies the render, then self-uninstalls — same pattern as\ninstall-gnome-usage.\n\nRegenerated marketplace.json (statusline [personal]) and added the README row.\n\nCo-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_01SishYPqHvuMnHP3JAGdUxQ
f2d7607	author	Will Norris
f2d7607	added	6
f2d7607	deleted	0
f2d7607	files	1
f2d7607	body	Generalizes the install-gnome-usage pattern into a reusable skill that\ngenerates the plugin dir, command, README entry, and site card.\n\nCo-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
90e9764	author	Will Norris
90e9764	added	3
90e9764	deleted	3
90e9764	files	1
90e9764	body	Self-removes after cloning wbniv/claude-usage, symlinking the GNOME\nextension, and enabling it — no residual token cost.\n\nCo-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
7ddf24d	author	Will Norris
7ddf24d	added	6
7ddf24d	deleted	0
7ddf24d	files	1
7ddf24d	body	gnome/extensions.json catalogs the Claude Usage Indicator extension\n(wbniv/claude-usage). gen-biohack-skills-page.sh renders a GNOME\nsection on biohack.net/claude/. README updated.\n\nCo-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
46b2fff	author	Will Norris
46b2fff	added	76
46b2fff	deleted	0
46b2fff	files	1
46b2fff	body	9 plugins (8 skills + biohack-shell), .claude-plugin/marketplace.json,\nvendor/ evaluation workflow, memories/ sync, plans/ curation scaffold.\n\nThree skill renames on migration:\n  cloudflare-static-site  → cf-static-site\n  cloudflare-domain-setup → cf-domain-setup\n  billing-tags            → aws-billing-tags\n\nCo-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
-->
