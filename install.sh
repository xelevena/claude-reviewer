#!/usr/bin/env bash
# install.sh — installs the /reviewer Claude Code command into a project.
#
# Usage (from anywhere):
#   bash /path/to/claude-reviewer/install.sh [TARGET_DIR]
#
# TARGET_DIR defaults to the current working directory.
# The command file is copied to TARGET_DIR/.claude/commands/reviewer.md

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$(pwd)}"
DEST_DIR="$TARGET_DIR/.claude/commands"
DEST_FILE="$DEST_DIR/reviewer.md"
SOURCE_FILE="$SCRIPT_DIR/commands/reviewer.md"

if [[ ! -f "$SOURCE_FILE" ]]; then
  echo "Error: source file not found at $SOURCE_FILE" >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

if [[ -f "$DEST_FILE" ]]; then
  echo "Existing reviewer.md found at $DEST_FILE — overwriting."
fi

cp "$SOURCE_FILE" "$DEST_FILE"
echo "Installed: $DEST_FILE"
echo "Use /reviewer in Claude Code to start a code review session."
