#!/usr/bin/env bash
# rank skill installer for Claude Code
# Usage: curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/install.sh | bash

set -euo pipefail

REPO="YOUR_USERNAME/claude-rank"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
INSTALL_DIR="${HOME}/.claude/skills/rank"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

ok()   { echo -e "  ${GREEN}✓${NC} $1"; }
warn() { echo -e "  ${YELLOW}⚠${NC}  $1"; }
err()  { echo -e "  ${RED}✗${NC} $1"; exit 1; }

echo ""
echo -e "${BOLD}rank — AI & SEO Readiness Auditor${NC}"
echo -e "Installing to ${INSTALL_DIR}"
echo ""

# Check for curl
command -v curl &>/dev/null || err "curl is required. Install it and retry."

# Create directories
mkdir -p "${INSTALL_DIR}/templates"
ok "Created skill directory"

# Download files
FILES=(
  "skills/rank/SKILL.md:SKILL.md"
  "skills/rank/checks.md:checks.md"
  "skills/rank/templates/llms.md:templates/llms.md"
  "skills/rank/templates/schema.md:templates/schema.md"
)

for entry in "${FILES[@]}"; do
  src="${entry%%:*}"
  dst="${entry##*:}"
  url="${BASE_URL}/${src}"

  if curl -fsSL "${url}" -o "${INSTALL_DIR}/${dst}" 2>/dev/null; then
    ok "Downloaded ${dst}"
  else
    err "Failed to download ${src}. Check your internet connection."
  fi
done

echo ""
echo -e "${GREEN}${BOLD}Installation complete!${NC}"
echo ""
echo "Usage in Claude Code:"
echo "  /rank https://example.com          → full audit"
echo "  /rank https://example.com quick    → fast score check"
echo "  /rank ./my-site fix                → auto-generate missing files"
echo "  /rank https://example.com llms     → generate llms.txt"
echo "  /rank https://example.com schema   → generate JSON-LD schema"
echo "  /rank https://example.com geo      → AI search engine readiness"
echo ""
echo "The skill is available immediately (Claude Code detects it live)."
echo "To uninstall: rm -rf ~/.claude/skills/rank"
echo ""
