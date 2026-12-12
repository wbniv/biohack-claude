---
description: Install Will's house-style rules into your Claude Code rules folder, then remove this command.
allowed-tools: Bash
---

Install the `house-rules` rule files by running these steps in order. If any step
fails, stop and report the error to the user rather than continuing.

1. Locate the bundled installer. The plugin's own directory is versioned and changes
   on every update, so find it rather than assume a path:
   ```bash
   set -euo pipefail
   CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
   SCRIPT="${CLAUDE_PLUGIN_ROOT:-}/scripts/install-house-rules.sh"
   if [ ! -f "$SCRIPT" ]; then
     SCRIPT=$(find "$CFG/plugins" "$HOME/.claude/plugins" -path '*house-rules*/scripts/install-house-rules.sh' -type f 2>/dev/null | head -n1 || true)
   fi
   [ -n "$SCRIPT" ] && [ -f "$SCRIPT" ] || { echo "could not locate install-house-rules.sh" >&2; exit 1; }
   echo "$SCRIPT"
   ```

2. Copy the rules into `rules/house-rules/` under the active config folder. A file
   already there that differs is backed up as `<name>.bak.<UTC time>` first:
   ```bash
   bash "<path printed in step 1>"
   ```

3. Verify the install: every rule file is in place.
   ```bash
   CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
   find "$CFG/rules/house-rules" -type f -name '*.md' | sort
   ```
   Show the output to the user. If no files are listed, stop here: do not proceed to removal.

4. Self-remove this one-shot installer:
   ```
   /plugin uninstall house-rules@biohack-claude
   ```

Tell the user the rules are installed in `rules/house-rules/` and load from their next
session; that they can edit them freely, re-install the plugin to update (a changed
file is backed up before it is replaced), and delete the folder to uninstall; and that
the installer has been removed. If `/plugin uninstall` did not run, ask them to run it.
