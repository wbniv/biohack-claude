---
description: Install and verify the Claude Usage Indicator for KDE Plasma 6 or GNOME Shell, then remove this installer.
allowed-tools: Bash
---

1. Run the bundled installer as the desktop user. It detects the session,
   runs the upstream `install.sh` from a temporary clone, and checks the
   user service and the selected desktop integration. Upstream may use
   `sudo` for missing Python packages.

   ```bash
   bash "${CLAUDE_PLUGIN_ROOT}/scripts/install.sh"
   ```

   If this fails, report the error and stop. Keep the installer available
   for a retry. Never restart the desktop or log the user out.

2. Report the verification result and explain the remaining setup.

   - **KDE Plasma 6** — The widget is installed. Right-click the panel,
     choose **Add Widgets**, and search for **Claude Usage**. If it isn't
     listed yet, sign out and back in when convenient.
   - **GNOME Shell** — Report the State from `gnome-extensions show`.
   - **Both** — Usage data needs a browser signed in to Claude.ai. Give
     the installed path printed by the script. In Chrome, open
     `chrome://extensions`, enable **Developer mode**, and choose **Load
     unpacked**. For Firefox, see the
     [browser setup guide](https://github.com/wbniv/claude-usage#installation).

3. Only after successful verification, remove this one-shot installer.

   ```bash
   claude plugin uninstall install-claude-usage@biohack-claude
   ```

   Confirm removal only if the command succeeds. Otherwise, report the
   error and give the user `/plugin uninstall install-claude-usage@biohack-claude`.
