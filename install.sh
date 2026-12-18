#!/usr/bin/env bash
# Copies the kit's skills and agents into ~/.claude, then sets up token savers (RTK + caveman default).
set -euo pipefail
KIT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
cp -R "$KIT/skills/." "$HOME/.claude/skills/"
cp "$KIT/agents/"*.md "$HOME/.claude/agents/"
echo "claude-kit: $(ls "$KIT/skills" | wc -l) skills, $(ls "$KIT/agents" | wc -l) agents installed to ~/.claude"

# Video skills, fetched from their own repos at install time (not stored in this kit).
TMPV="$(mktemp -d)"
if git clone -q --depth 1 https://github.com/remotion-dev/skills "$TMPV/remotion" 2>/dev/null; then
  cp -R "$TMPV/remotion/skills/." "$HOME/.claude/skills/" && echo "claude-kit: Remotion skills on"
else echo "claude-kit: Remotion skills skipped (clone failed)"; fi
if git clone -q --depth 1 https://github.com/Vincentwei1021/video-shotcraft "$TMPV/shotcraft" 2>/dev/null; then
  rm -rf "$TMPV/shotcraft/.git"; rm -rf "$HOME/.claude/skills/video-shotcraft"
  mv "$TMPV/shotcraft" "$HOME/.claude/skills/video-shotcraft" && echo "claude-kit: video-shotcraft on"
else echo "claude-kit: video-shotcraft skipped (clone failed)"; fi
rm -rf "$TMPV"

# RTK: filters command output before it reaches Claude. Checksum-verified release binary.
export PATH="$HOME/.local/bin:$PATH"
if ! command -v rtk >/dev/null 2>&1; then
  sh "$KIT/tools/rtk-install.sh" </dev/null >/dev/null 2>&1 || echo "claude-kit: RTK install skipped (download failed)"
fi
if command -v rtk >/dev/null 2>&1; then
  rtk init -g --agent claude --auto-patch </dev/null >/dev/null 2>&1 && echo "claude-kit: RTK hook on" || echo "claude-kit: RTK hook setup failed"
fi

# Caveman (short replies) on by default, once.
MD="$HOME/.claude/CLAUDE.md"
if ! grep -q "claude-kit:caveman" "$MD" 2>/dev/null; then
  printf '\n<!-- claude-kit:caveman -->\nStart every session in caveman mode (skill `caveman`): short answers, all technical facts kept. Reply in the user'"'"'s language. Turn off when the user says "normal mode".\n' >> "$MD"
fi
echo "claude-kit: caveman default on"
