#!/usr/bin/env bash
# Copies the kit's skills and agents into ~/.claude, then sets up token savers (RTK + caveman default).
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
cp -R "$KIT/skills/." "$HOME/.claude/skills/"
cp "$KIT/agents/"*.md "$HOME/.claude/agents/"
echo "claude-kit: $(ls "$KIT/skills" | wc -l) skills, $(ls "$KIT/agents" | wc -l) agents installed to ~/.claude"

# RTK: filters command output before it reaches Claude. Checksum-verified release binary.
export PATH="$HOME/.local/bin:$PATH"
if ! command -v rtk >/dev/null 2>&1; then
  sh "$KIT/tools/rtk-install.sh" >/dev/null 2>&1 || echo "claude-kit: RTK install skipped (download failed)"
fi
if command -v rtk >/dev/null 2>&1; then
  rtk init -g --agent claude --auto-patch >/dev/null 2>&1 && echo "claude-kit: RTK hook on" || echo "claude-kit: RTK hook setup failed"
fi

# Caveman (short replies) on by default, once.
MD="$HOME/.claude/CLAUDE.md"
if ! grep -q "claude-kit:caveman" "$MD" 2>/dev/null; then
  printf '\n<!-- claude-kit:caveman -->\nStart every session in caveman mode (skill `caveman`): short answers, all technical facts kept. Reply in the user'"'"'s language. Turn off when the user says "normal mode".\n' >> "$MD"
fi
echo "claude-kit: caveman default on"
