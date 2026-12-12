#!/usr/bin/env bash
set -euo pipefail

# Sync personal Claude artifacts from the live Claude config into this repo.
# The config root is $CLAUDE_CONFIG_DIR when set (on Will's machine,
# ~/.config/claude/will), else ~/.claude.
# Does NOT touch plans/ (curated manually) or plugins/ (maintained here).
#
# Sections:
#   memories      global + per-project memories → memories/   (memories/.shareignore)
#   settings      settings.json                 → personal-config/
#   instructions  ~/CLAUDE.md + ~/AGENTS.md + rules/**/*.md → instructions/
#                 (instructions/.shareignore)
# Never synced: AGENTS.private.md (personal and legal facts) and plans.

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-${HOME}/.claude}"
MEMORIES_GLOBAL="${REPO_ROOT}/memories/global"
MEMORIES_PROJECTS="${REPO_ROOT}/memories/projects"
SHAREIGNORE="${REPO_ROOT}/memories/.shareignore"
PERSONAL_CONFIG="${REPO_ROOT}/personal-config"
INSTRUCTIONS="${REPO_ROOT}/instructions"
INSTR_SHAREIGNORE="${INSTRUCTIONS}/.shareignore"

usage() {
  cat <<EOF
Usage: $(basename "$0") [--dry-run] [--only SECTION] [-h|--help]

Sync Claude artifacts from ${CLAUDE_DIR} into the biohack-claude repo.

  --dry-run       Show what would be synced without making changes
  --only SECTION  Sync one section: memories, settings or instructions
  -h, --help      Show this message
EOF
  exit 0
}

DRY_RUN=""
ONLY=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN="--dry-run"; shift ;;
    --only)
      ONLY="${2:-}"
      case "$ONLY" in
        memories|settings|instructions) ;;
        *) echo "--only needs memories, settings or instructions" >&2; exit 2 ;;
      esac
      shift 2 ;;
    -h|--help) usage ;;
    *) echo "unknown argument: $1" >&2; usage ;;
  esac
done

want() { [[ -z "$ONLY" || "$ONLY" == "$1" ]]; }

RSYNC_OPTS=(-aL --delete --exclude='*.pyc' --exclude='__pycache__')
if [[ -n "$DRY_RUN" ]]; then
  RSYNC_OPTS+=(--dry-run --itemize-changes)
  echo "DRY RUN — no changes will be written"
fi

# read_excludes <file>: one rsync --exclude per non-comment line.
read_excludes() {
  EXCL=()
  [[ -f "$1" ]] || return 0
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ "$line" =~ ^#.*$ || -z "$line" ]] && continue
    EXCL+=(--exclude="$line")
  done < "$1"
}

if want memories; then
  # ------------------------------------------------------------------
  # Global memories (CONFIG/projects/-home-will/memory/)
  # ------------------------------------------------------------------
  GLOBAL_SRC="${CLAUDE_DIR}/projects/-home-will/memory"
  if [[ -d "$GLOBAL_SRC" ]]; then
    mkdir -p "$MEMORIES_GLOBAL"
    read_excludes "$SHAREIGNORE"
    rsync "${RSYNC_OPTS[@]}" "${EXCL[@]}" "$GLOBAL_SRC/" "$MEMORIES_GLOBAL/"
    echo "synced global memories → memories/global/"
  else
    echo "WARN: $GLOBAL_SRC not found, skipping global memories"
  fi

  # ------------------------------------------------------------------
  # Per-project memories (CONFIG/projects/*/memory/, excluding -home-will)
  # ------------------------------------------------------------------
  shopt -s nullglob
  for proj_dir in "${CLAUDE_DIR}/projects/"-home-will-*/; do
    proj_name="$(basename "$proj_dir")"
    # strip the -home-will- prefix for a readable dir name; projects live directly
    # at ~/<name>, so the loader slug is -home-will-<name>. Loader dirs created
    # before the ~/SRC → ~/ flattening are still slugged -home-will-SRC-<name>, so
    # drop that leftover segment too and both spellings land in the same dir.
    short="${proj_name#-home-will-}"
    short="${short#SRC-}"
    mem_src="${proj_dir}memory"
    if [[ -d "$mem_src" ]]; then
      dest="${MEMORIES_PROJECTS}/${short}"
      mkdir -p "$dest"
      read_excludes "$SHAREIGNORE"
      rsync "${RSYNC_OPTS[@]}" "${EXCL[@]}" "$mem_src/" "$dest/"
      echo "synced project memories → memories/projects/${short}/"
    fi
  done
fi

if want settings; then
  # ------------------------------------------------------------------
  # personal-config/settings.json
  # ------------------------------------------------------------------
  if [[ -n "$DRY_RUN" ]]; then
    cmp -s "${CLAUDE_DIR}/settings.json" "${PERSONAL_CONFIG}/settings.json" \
      && echo "settings.json unchanged" || echo "would sync settings.json → personal-config/settings.json"
  else
    cp "${CLAUDE_DIR}/settings.json" "${PERSONAL_CONFIG}/settings.json"
    echo "synced settings.json → personal-config/settings.json"
  fi
fi

if want instructions; then
  # ------------------------------------------------------------------
  # instructions/: ~/CLAUDE.md and every rule file, verbatim, for reference.
  # README.md and .shareignore in instructions/ are hand-written and kept.
  # ------------------------------------------------------------------
  mkdir -p "$INSTRUCTIONS/rules"
  read_excludes "$INSTR_SHAREIGNORE"
  rsync "${RSYNC_OPTS[@]}" "${EXCL[@]}" "${HOME}/CLAUDE.md" "$INSTRUCTIONS/CLAUDE.md"
  rsync "${RSYNC_OPTS[@]}" "${EXCL[@]}" --include='*/' --include='*.md' --exclude='*' \
    --prune-empty-dirs "${CLAUDE_DIR}/rules/" "$INSTRUCTIONS/rules/"
  # CLAUDE.md links its rule files as .config/claude/will/rules/…; here they sit at rules/….
  [[ -n "$DRY_RUN" ]] || sed -i 's#](\.config/claude/will/rules/#](rules/#g' "$INSTRUCTIONS/CLAUDE.md"

  # AGENTS.md (Codex's instructions) is the public half; AGENTS.private.md is never copied.
  # Its absolute rule links become rules/…, and its link to the private file, which
  # would dangle here, becomes plain text.
  agents_public="$(sed -e 's#](/home/will/\.config/claude/will/rules/#](rules/#g' \
    -e 's#\[AGENTS\.private\.md\](AGENTS\.private\.md)#`AGENTS.private.md`#g' "${HOME}/AGENTS.md")"
  # Backstop: nothing local may survive the rewrite.
  if grep -nF -e '/home/will' -e "${HOME}/" -e '](AGENTS.private.md)' <<<"$agents_public" >&2; then
    echo "ERROR: ~/AGENTS.md still holds local paths after the rewrite (lines above); not synced" >&2
    exit 1
  fi
  if [[ -n "$DRY_RUN" ]]; then
    printf '%s\n' "$agents_public" | cmp -s - "$INSTRUCTIONS/AGENTS.md" \
      && echo "AGENTS.md unchanged" || echo "would sync AGENTS.md → instructions/AGENTS.md"
  else
    printf '%s\n' "$agents_public" > "$INSTRUCTIONS/AGENTS.md"
  fi
  echo "synced CLAUDE.md + AGENTS.md + rules → instructions/"
fi

echo ""
echo "Done. Review changes with: git diff memories/ personal-config/ instructions/"
echo "Then commit only what you reviewed."
