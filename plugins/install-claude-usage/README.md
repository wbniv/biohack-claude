# install-claude-usage

Install the [Claude Usage Indicator](https://github.com/wbniv/claude-usage)
from a KDE Plasma 6 or GNOME Shell 45–50 desktop session. You'll need Git,
rsync, Python 3 and a running systemd user session.

```
/plugin install install-claude-usage@biohack-claude
/install-claude-usage:install-claude-usage
```

The command detects your desktop and runs the upstream installer from a
temporary checkout. It verifies the local data service and panel integration
before removing the installer plugin. The indicator and service stay installed.

- **KDE Plasma** — Right-click the panel, choose **Add Widgets**, and search
  for **Claude Usage**. If it isn't listed yet, sign out and back in.
- **GNOME** — The installer enables the extension and reports its state.
  If GNOME Shell hasn't discovered it yet, sign out and back in, then rerun
  the installer command.

To start receiving data, load the browser extension where you're signed in to
Claude.ai. In Chrome, open `chrome://extensions`, enable **Developer mode**,
and choose **Load unpacked**. Select the directory printed by the installer
(normally `~/.local/share/claude-usage/chrome-extension`). For Firefox, follow
the [upstream browser setup guide](https://github.com/wbniv/claude-usage#installation).
