#!/usr/bin/env bash
# Copies the kit's skills and agents into ~/.claude (overwrites same-name entries only).
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
cp -R "$KIT/skills/." "$HOME/.claude/skills/"
cp "$KIT/agents/"*.md "$HOME/.claude/agents/"
echo "claude-kit: $(ls "$KIT/skills" | wc -l) skills, $(ls "$KIT/agents" | wc -l) agents installed to ~/.claude"
