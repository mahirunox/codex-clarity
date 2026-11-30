#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="codex-clarity"
CODEX_BASE="${CODEX_HOME:-${HOME}/.codex}"

DO_AGENTS=false
DO_ANTIGRAVITY=false
DO_CLAUDE=false
DO_CODEX=false
DO_CURSOR=false
DRY_RUN=false
PROJECT_DIR=""
ANY_TARGET=false

usage() {
  cat <<'EOF'
Usage: bash uninstall.sh [OPTIONS]

Uninstall 'codex-clarity' from one or more AI agent platforms.
Flags can be combined (e.g., bash uninstall.sh --claude --codex).

Global Targets:
  --agents             Universal Agent Skills path (~/.agents/skills/codex-clarity) [default]
  --antigravity, --agy Antigravity plugin (~/.gemini/config/plugins/codex-clarity)
  --claude             Claude Code global skill (~/.claude/skills/codex-clarity)
  --codex              Codex CLI global skill (${CODEX_HOME:-~/.codex}/skills/codex-clarity)
  --cursor             Cursor global skill (~/.cursor/skills/codex-clarity)
  --all                Uninstall from all five global targets above

Project-Local Scope:
  --project <dir>      Remove from <dir> instead of $HOME (defaults to <dir>/.agents/skills,
                       or combines with --claude / --codex / --cursor / --agents)

Other Options:
  --dry-run            Preview planned removals without deleting files
  -h, --help           Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agents)
      DO_AGENTS=true
      ANY_TARGET=true
      shift
      ;;
    --antigravity|--agy)
      DO_ANTIGRAVITY=true
      ANY_TARGET=true
      shift
      ;;
    --claude)
      DO_CLAUDE=true
      ANY_TARGET=true
      shift
      ;;
    --codex)
      DO_CODEX=true
      ANY_TARGET=true
      shift
      ;;
    --cursor)
      DO_CURSOR=true
      ANY_TARGET=true
      shift
      ;;
    --all)
      DO_AGENTS=true
      DO_ANTIGRAVITY=true
      DO_CLAUDE=true
      DO_CODEX=true
      DO_CURSOR=true
      ANY_TARGET=true
      shift
      ;;
    --project)
      if [[ $# -lt 2 || -z "${2:-}" ]]; then
        echo "Error: --project requires a target directory path." >&2
        exit 1
      fi
      PROJECT_DIR="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      echo "Run 'bash uninstall.sh --help' for usage." >&2
      exit 1
      ;;
  esac
done

if [[ "${ANY_TARGET}" == false ]]; then
  DO_AGENTS=true
fi

remove_target() {
  local label="$1"
  local dest="$2"
  if [[ -d "${dest}" ]]; then
    if [[ "${DRY_RUN}" == true ]]; then
      echo "[dry-run] Would remove ${label} -> ${dest}"
      return
    fi
    rm -rf "${dest}"
    echo "Removed ${label} -> ${dest}"
  else
    echo "Not installed (${label}): ${dest}"
  fi
}

if [[ -n "${PROJECT_DIR}" ]]; then
  PROJECT_DIR="${PROJECT_DIR%/}"
  [[ "${DO_AGENTS}" == true ]] && remove_target "project universal skill" "${PROJECT_DIR}/.agents/skills/${SKILL_NAME}"
  [[ "${DO_CLAUDE}" == true ]] && remove_target "project Claude Code skill" "${PROJECT_DIR}/.claude/skills/${SKILL_NAME}"
  [[ "${DO_CODEX}" == true ]] && remove_target "project Codex skill" "${PROJECT_DIR}/.codex/skills/${SKILL_NAME}"
  [[ "${DO_CURSOR}" == true ]] && remove_target "project Cursor skill" "${PROJECT_DIR}/.cursor/skills/${SKILL_NAME}"
else
  [[ "${DO_AGENTS}" == true ]] && remove_target "universal Agent Skill" "${HOME}/.agents/skills/${SKILL_NAME}"
  [[ "${DO_ANTIGRAVITY}" == true ]] && remove_target "Antigravity plugin" "${HOME}/.gemini/config/plugins/${SKILL_NAME}"
  [[ "${DO_CLAUDE}" == true ]] && remove_target "Claude Code skill" "${HOME}/.claude/skills/${SKILL_NAME}"
  [[ "${DO_CODEX}" == true ]] && remove_target "Codex CLI skill" "${CODEX_BASE}/skills/${SKILL_NAME}"
  [[ "${DO_CURSOR}" == true ]] && remove_target "Cursor skill" "${HOME}/.cursor/skills/${SKILL_NAME}"
fi
