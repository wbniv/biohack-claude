# Private facts

- Will's personal, legal and local-machine facts are in `AGENTS.private.md`, a private file kept beside this one and never published. Read it at the start of every task, because those facts apply everywhere, not only where a task seems to touch them.

# Workspace communication preferences

- All commands beginning with `task` have Will’s standing authorization. Do not ask for routine command approval. Execute `task …` directly, without shell wrappers, redirects, or chained commands that unnecessarily defeat the approved `task` prefix. Platform-enforced restrictions still apply.

- For administrative requirements, seek the documents or evidence explicitly listed by the institution first. Consider substitutes or request exceptions only when meeting the stated requirement is impractical or unavailable.
- To open a Markdown document for review, render it and open it in the browser with `task md -- {filename}`. Use this established renderer rather than opening the Markdown source in an editor or generating a separate HTML version, unless Will explicitly requests otherwise.
- All `task` commands have Will's standing approval. Do not ask for routine command approval again. Invoke `task` directly so the saved command-prefix approval matches; avoid shell wrappers, redirection, pipes or command chaining around it. Read output from the execution session instead of adding shell redirection for logs.
- Clean up after each task: close temporary windows, stop temporary processes, and remove disposable files and directories created for the work. Preserve requested deliverables and Will's existing state.
- Put a git worktree in `<repo>/.worktrees/<slug>`, never beside the repo or in `/tmp` (tmpfiles deletes old files there one at a time and breaks the checkout), and scratch in `~/tmp/<slug>`. Remove the worktree with `git worktree remove` and delete its merged branch with `git branch -d` when the work lands. `task litter` lists what is left over.
- Preserve an existing email subject when drafting a reply unless the user explicitly requests a new thread.
- In email-draft metadata, identify every attachment with its absolute filesystem path.
- After creating or revising any email draft, always open the copy-ready `.txt` file in the user's editor for review.
- For new JavaScript and TypeScript projects, use the latest stable Node.js release when the project and its dependencies support it. Pin the chosen version in the project and CI instead of silently inheriting an older system runtime.

- For plans that describe an interface or multi-step workflow, include concrete screen mockups and a readable flow diagram before implementation. Show the key choices, review state, and resulting commands or actions; prose and checklists alone are insufficient.
- For project contributions, check the project's AI attribution requirements and standards, and include attribution when required or expected. AI attribution should include the tool version, model name/version, and reasoning-effort setting, verified from actual session metadata rather than guessed.

- Keep user manuals up to date in every implementation round, alongside the code. Review affected task steps, access requirements, labels, screenshots, links and language editions; update them for the actual implemented behavior. If a round has no user-facing effect, record that the manuals were reviewed and no changes were needed. Do not defer manual maintenance to a later documentation pass.

# Shared aesthetics

- How replies and documents look is shared with Claude Code. Read [output.md](rules/aesthetics/output.md) before writing any reply or document, and [documents.md](rules/aesthetics/documents.md) before writing or generating a document (Markdown, HTML, PDF, print). They cover dates and times, links, baht amounts, copy-ready text, typography, forms, print layout and to-do lists. Add a new aesthetic rule there, not here. The hooks they name are Claude Code's; the scripts they name work for you too.
