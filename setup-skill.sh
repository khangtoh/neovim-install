#!/usr/bin/env bash
# setup-skill.sh
# Installs the setup-lazyvim skill into ~/.claude/skills/
# so it becomes available as /setup-lazyvim in every Claude Code session.
#
# Usage:
#   git clone https://github.com/YOUR_USERNAME/neovim-install.git ~/.claude/skills/neovim-install
#   cd ~/.claude/skills/neovim-install && ./setup-skill.sh

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
SKILL_NAME="setup-lazyvim"
SKILL_SRC="$REPO_DIR/$SKILL_NAME"
SKILL_DEST="$SKILLS_DIR/$SKILL_NAME"

echo "⚡ neovim-install: registering Claude Code skill..."
echo ""

# Verify skill source exists
if [ ! -f "$SKILL_SRC/SKILL.md" ]; then
  echo "❌ Error: $SKILL_SRC/SKILL.md not found."
  echo "   Make sure you cloned the full repo and are running this script from its root."
  exit 1
fi

# Create skills dir if needed
mkdir -p "$SKILLS_DIR"

# Remove stale symlink or directory at destination
if [ -L "$SKILL_DEST" ]; then
  rm "$SKILL_DEST"
elif [ -d "$SKILL_DEST" ]; then
  rm -rf "$SKILL_DEST"
fi

# Symlink the skill folder
ln -s "$SKILL_SRC" "$SKILL_DEST"

echo "✅ Skill installed: $SKILL_DEST -> $SKILL_SRC"
echo ""
echo "Open Claude Code in any directory and run:"
echo ""
echo "  /setup-lazyvim"
echo ""
echo "To update: cd $REPO_DIR && git pull && ./setup-skill.sh"
echo "To uninstall: rm $SKILL_DEST"
