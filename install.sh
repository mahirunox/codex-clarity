#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="codex-clarity"
SKILL_SRC="${SCRIPT_DIR}/skills/${SKILL_NAME}"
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
Usage: bash install.sh [OPTIONS]

Install the 'codex-clarity' skill across one or more AI agent platforms.
Flags can be combined (e.g., bash install.sh --claude --codex).

Global Targets:
  --agents             Universal Agent Skills path (~/.agents/skills/codex-clarity) [default]
  --antigravity, --agy Antigravity full plugin (~/.gemini/config/plugins/codex-clarity)
  --claude             Claude Code global skill (~/.claude/skills/codex-clarity)
  --codex              Codex CLI global skill (${CODEX_HOME:-~/.codex}/skills/codex-clarity)
  --cursor             Cursor global skill (~/.cursor/skills/codex-clarity)
  --all                Install to all five global targets above

Project-Local Scope:
  --project <dir>      Install into <dir> instead of $HOME (defaults to <dir>/.agents/skills,
                       or combines with --claude / --codex / --cursor / --agents)

Other Options:
  --dry-run            Preview planned install paths without writing files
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
      echo "Run 'bash install.sh --help' for usage." >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "${SKILL_SRC}/SKILL.md" ]]; then
  echo "Error: Skill source not found at ${SKILL_SRC}/SKILL.md" >&2
  exit 1
fi

if [[ "${ANY_TARGET}" == false ]]; then
  DO_AGENTS=true
fi

install_skill_dir() {
  local label="$1"
  local dest="$2"
  if [[ "${DRY_RUN}" == true ]]; then
    echo "[dry-run] Would install ${label} -> ${dest}"
    return
  fi
  mkdir -p "$(dirname "${dest}")"
  rm -rf "${dest}"
  cp -R "${SKILL_SRC}" "${dest}"
  echo "Installed ${label} -> ${dest}"
}

install_antigravity_plugin() {
  local dest="$1"
  if [[ "${DRY_RUN}" == true ]]; then
    echo "[dry-run] Would install Antigravity plugin -> ${dest}"
    return
  fi
  mkdir -p "${dest}/assets" "${dest}/skills"
  rm -rf "${dest}/skills/${SKILL_NAME}"
  cp "${SCRIPT_DIR}/plugin.json" "${dest}/plugin.json"
  cp "${SCRIPT_DIR}/README.md" "${dest}/README.md"
  if [[ -f "${SCRIPT_DIR}/README.zh-CN.md" ]]; then
    cp "${SCRIPT_DIR}/README.zh-CN.md" "${dest}/README.zh-CN.md"
  fi
  cp "${SCRIPT_DIR}/assets/logo.svg" "${dest}/assets/logo.svg"
  cp -R "${SKILL_SRC}" "${dest}/skills/${SKILL_NAME}"
  echo "Installed Antigravity plugin -> ${dest}"
}

if [[ -n "${PROJECT_DIR}" ]]; then
  if [[ "${DO_ANTIGRAVITY}" == true ]]; then
    echo "Note: --antigravity installs as a global plugin; skipping inside --project mode." >&2
  fi
  PROJECT_DIR="${PROJECT_DIR%/}"
  [[ "${DO_AGENTS}" == true ]] && install_skill_dir "project universal skill" "${PROJECT_DIR}/.agents/skills/${SKILL_NAME}"
  [[ "${DO_CLAUDE}" == true ]] && install_skill_dir "project Claude Code skill" "${PROJECT_DIR}/.claude/skills/${SKILL_NAME}"
  [[ "${DO_CODEX}" == true ]] && install_skill_dir "project Codex skill" "${PROJECT_DIR}/.codex/skills/${SKILL_NAME}"
  [[ "${DO_CURSOR}" == true ]] && install_skill_dir "project Cursor skill" "${PROJECT_DIR}/.cursor/skills/${SKILL_NAME}"
else
  [[ "${DO_AGENTS}" == true ]] && install_skill_dir "universal Agent Skill" "${HOME}/.agents/skills/${SKILL_NAME}"
  [[ "${DO_ANTIGRAVITY}" == true ]] && install_antigravity_plugin "${HOME}/.gemini/config/plugins/${SKILL_NAME}"
  [[ "${DO_CLAUDE}" == true ]] && install_skill_dir "Claude Code skill" "${HOME}/.claude/skills/${SKILL_NAME}"
  [[ "${DO_CODEX}" == true ]] && install_skill_dir "Codex CLI skill" "${CODEX_BASE}/skills/${SKILL_NAME}"
  [[ "${DO_CURSOR}" == true ]] && install_skill_dir "Cursor skill" "${HOME}/.cursor/skills/${SKILL_NAME}"
fi
