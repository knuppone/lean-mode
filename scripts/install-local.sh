#!/usr/bin/env bash
# Install Lean into local Cursor, Claude Code, and Codex plugin locations.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="lean"

install_cursor() {
  local dest="${HOME}/.cursor/plugins/local/${NAME}"
  mkdir -p "$(dirname "$dest")"
  ln -sfn "$ROOT" "$dest"
  echo "Cursor: linked ${dest} -> ${ROOT}"
  echo "  Reload Cursor (or restart) so /lean-mode shows up."
}

install_claude() {
  if ! command -v claude >/dev/null 2>&1; then
    echo "Claude Code: 'claude' not on PATH. Skip, or run later:"
    echo "  claude plugin marketplace add ${ROOT}"
    echo "  claude plugin install ${NAME}@${NAME}"
    return 0
  fi
  claude plugin marketplace add "$ROOT" || true
  claude plugin install "${NAME}@${NAME}" --scope user || true
  echo "Claude Code: marketplace add + install attempted for ${NAME}@${NAME}"
}

install_codex() {
  if ! command -v codex >/dev/null 2>&1; then
    echo "Codex: 'codex' not on PATH. Skip, or run later:"
    echo "  codex plugin marketplace add ${ROOT}"
    echo "  codex plugin add ${NAME}@${NAME}"
    return 0
  fi
  codex plugin marketplace add "$ROOT" || true
  codex plugin add "${NAME}@${NAME}" || true
  echo "Codex: marketplace add + plugin add attempted for ${NAME}@${NAME}"
}

echo "Installing Lean from ${ROOT}"
install_cursor
install_claude
install_codex
echo "Done. Prefer /lean-mode for non-trivial work."
