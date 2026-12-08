#!/usr/bin/env bash
# Install Lean into local Cursor, Claude Code, and Codex plugin locations.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="lean"
VERSION="$(python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['version'])" "$ROOT/plugin.json")"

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
    echo "  claude plugin update ${NAME}@${NAME}"
    return 0
  fi
  claude plugin marketplace add "$ROOT" || true
  claude plugin install "${NAME}@${NAME}" --scope user || true
  # Same-version reinstall is a no-op. Update refreshes after plugin.json version bumps.
  claude plugin update "${NAME}@${NAME}" -y --scope user || true
  echo "Claude Code: marketplace add + install/update attempted for ${NAME}@${NAME} (${VERSION})"
}

install_codex() {
  if ! command -v codex >/dev/null 2>&1; then
    echo "Codex: 'codex' not on PATH. Skip, or run later:"
    echo "  codex plugin marketplace add ${ROOT}"
    echo "  codex plugin add ${NAME}@${NAME}"
    return 0
  fi
  # Refresh the marketplace entry so catalog edits (local ./ source) are picked up.
  codex plugin marketplace remove "$NAME" || true
  codex plugin marketplace add "$ROOT" || true
  # Remove first so a new version lands in a fresh cache dir instead of a stale 0.x.y copy.
  codex plugin remove "${NAME}@${NAME}" || true
  codex plugin add "${NAME}@${NAME}" || true
  echo "Codex: marketplace refresh + reinstall attempted for ${NAME}@${NAME} (${VERSION})"
}

echo "Installing Lean ${VERSION} from ${ROOT}"
install_cursor
install_claude
install_codex
echo "Done. Prefer /lean-mode for non-trivial work."
echo "Note: Claude/Codex only pick up content changes when plugin.json version changes, then reinstall/update."
