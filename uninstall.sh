#!/usr/bin/env bash
# Uninstall the rank skill from Claude Code

set -euo pipefail

INSTALL_DIR="${HOME}/.claude/skills/rank"

if [ -d "${INSTALL_DIR}" ]; then
  rm -rf "${INSTALL_DIR}"
  echo "✓ Removed ${INSTALL_DIR}"
  echo "rank skill uninstalled."
else
  echo "rank skill not found at ${INSTALL_DIR} — nothing to do."
fi
