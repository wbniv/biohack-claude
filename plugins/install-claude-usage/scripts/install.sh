#!/usr/bin/env bash
set -euo pipefail

fail() {
    echo "$*" >&2
    exit 1
}

# Upstream selects GNOME for every non-KDE session. Match whole XDG
# tokens (including ubuntu:GNOME) and pass it an unambiguous desktop.
session=${XDG_CURRENT_DESKTOP:-${XDG_SESSION_DESKTOP:-}}
data=${XDG_DATA_HOME:-"$HOME/.local/share"}
case ":${session,,}:" in
    *:kde:*|*:plasma:*|*:plasmawayland:*|*:plasmax11:*)
        desktop=KDE
        [[ ${KDE_SESSION_VERSION:-6} == 6 ]] || fail "Claude Usage requires KDE Plasma 6."
        target="$data/plasma/plasmoids/org.indri.claude-usage"
        ;;
    *:gnome:*)
        desktop=GNOME
        command -v gnome-extensions >/dev/null || fail "gnome-extensions is required."
        target="$data/gnome-shell/extensions/claude-usage@indri.studio"
        ;;
    *) fail "Run this installer from KDE Plasma 6 or GNOME Shell (detected ${session:-no desktop})." ;;
esac

if command -v claude-usage-setup >/dev/null; then
    fail "The Claude Usage system package is installed. Use claude-usage-setup to avoid conflicting services."
fi
[[ ! -L $target ]] || fail "Move the symlink at $target aside before installing to avoid writing into its source."

src=$(mktemp -d)
trap 'rm -rf -- "$src"' EXIT
git clone --depth 1 https://github.com/wbniv/claude-usage.git "$src"
# rsync in the upstream KDE installer needs the parent directory to exist.
mkdir -p "${target%/*}"
XDG_CURRENT_DESKTOP=$desktop CLAUDE_USAGE_BOOTSTRAP=1 bash "$src/install.sh"

systemctl --user is-active claude-usage-fetch.service ||
    fail "Check the data service with systemctl --user status claude-usage-fetch.service."
browser="$data/claude-usage/chrome-extension"
[[ -s $browser/manifest.json ]] || fail "Missing browser extension in $browser."
if [[ $desktop == KDE ]]; then
    [[ -s $target/metadata.json && -s $target/contents/ui/main.qml ]] || fail "Incomplete Plasma widget in $target."
    if command -v kpackagetool6 >/dev/null; then
        kpackagetool6 --type Plasma/Applet --show org.indri.claude-usage
    fi
    echo "KDE Plasma widget installed in $target."
else
    [[ -s $target/extension.js && -s $target/schemas/gschemas.compiled ]] || fail "Incomplete GNOME extension in $target."
    info=$(LC_ALL=C gnome-extensions show claude-usage@indri.studio) ||
        fail "GNOME Shell hasn't loaded the extension. Sign out and back in, then rerun this installer."
    echo "$info"
    grep -Eq '^[[:space:]]*State:[[:space:]]+(ACTIVE|ENABLED)$' <<<"$info" ||
        fail "GNOME Shell reports that the extension is not active. Check the state above before retrying."
fi
echo "Load the unpacked Chrome extension from $browser."
