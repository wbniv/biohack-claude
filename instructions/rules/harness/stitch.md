# Harness: Stitch MCP

Workarounds for how the Stitch MCP server behaves today. Loaded in every session, because no file path signals design work. Delete an entry when its re-check passes.

**Stitch MCP quota management.** Prefer `edit_screens` and `generate_screen_from_text` for precise control. When they start failing (free-tier daily quota exhausted), switch to `generate_variants` for the rest of the day — quotas reset the next day.
- Observed: on record by 2026‑11‑22 (the free tier).
- Re-check: when `edit_screens` fails, read the error. When it no longer reports a daily quota, delete this entry.
