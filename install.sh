#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/cellexec/skill_vimstyle.git"
SKILL_NAME="vimstyle-ui"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
TMP_DIR="$(mktemp -d)"

cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

echo "Installing skill: $SKILL_NAME"

# Clone latest version
git clone --depth 1 "$REPO" "$TMP_DIR/repo" 2>/dev/null

# Create target directory
mkdir -p "$SKILL_DIR"

# Copy skill file
cp "$TMP_DIR/repo/.claude/skills/$SKILL_NAME/SKILL.md" "$SKILL_DIR/SKILL.md"

echo "Installed to $SKILL_DIR/SKILL.md"
echo ""
echo "The skill is now available in all Claude Code sessions."
echo "Trigger it by saying: /vimstyle-ui or asking to 'build a vim-style page'"
