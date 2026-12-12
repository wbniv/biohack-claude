#!/usr/bin/env bash
# install-house-rules.sh: copy the plugin's bundled rules into the user's Claude Code rules folder.
#
# Destination: ${CLAUDE_CONFIG_DIR:-~/.claude}/rules/house-rules/, where Claude Code loads them in
# every project from the next session on. A file that exists and differs is backed up as
# <name>.bak.<UTC> before it is replaced, so neither your edits nor an older version are lost.
# Re-run to update. To uninstall, delete the house-rules folder.
set -euo pipefail

case "${1:-}" in
    -h|--help)
        echo "Usage: install-house-rules.sh [RULES_SRC_DIR]"
        echo "Copies RULES_SRC_DIR (default: the plugin's rules/) into \${CLAUDE_CONFIG_DIR:-~/.claude}/rules/house-rules/."
        exit 0 ;;
esac

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
src=${1:-$here/../rules}
src=$(cd "$src" && pwd)
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/rules/house-rules"
stamp=$(date -u +%Y%m%dT%H%M%SZ)

n=0
backups=0
while IFS= read -r -d '' f; do
    rel=${f#"$src"/}
    target=$dest/$rel
    mkdir -p "$(dirname "$target")"
    if [[ ! -e $target ]]; then
        cp "$f" "$target"
        state="new"
    elif cmp -s "$f" "$target"; then
        state="unchanged"
    else
        cp -p "$target" "$target.bak.$stamp"
        cp "$f" "$target"
        state="replaced; previous copy kept as $(basename "$target").bak.$stamp"
        backups=$((backups + 1))
    fi
    printf '  %-26s %s\n' "$rel" "$state"
    n=$((n + 1))
done < <(find "$src" -type f -name '*.md' -print0 | sort -z)

((n > 0)) || { echo "no rules found in $src" >&2; exit 1; }
echo "$n rules in $dest ($backups backed up)"
