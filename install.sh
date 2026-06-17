#!/usr/bin/env bash
# Install DouFlow public Skill into a local AI tool skills directory.
# MCP config must still be copied from DouFlow Desktop settings.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILL_SRC="$ROOT/skills/douflow-agent/SKILL.md"

usage() {
  cat <<'EOF'
Usage: ./install.sh <tool>

Tools:
  claude   Install to ~/.claude/skills/douflow-agent/SKILL.md
  cursor   Install to ~/.cursor/skills/douflow-agent/SKILL.md
  codex    Install to ~/.codex/skills/douflow-agent/SKILL.md

WorkBuddy and OpenClaw/Xiaolongxia usually use their own MCP / Skills settings.
Copy the Skill text and MCP config from DouFlow Desktop when using those tools.

After installing the Skill, open DouFlow Desktop:
  Settings -> Agent / Skills Integration -> Copy MCP Config
Then paste the MCP config into your AI tool.
EOF
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ] || [ $# -ne 1 ]; then
  usage
  exit 0
fi

case "$1" in
  claude)
    TARGET="$HOME/.claude/skills/douflow-agent/SKILL.md"
    ;;
  cursor)
    TARGET="$HOME/.cursor/skills/douflow-agent/SKILL.md"
    ;;
  codex)
    TARGET="$HOME/.codex/skills/douflow-agent/SKILL.md"
    ;;
  *)
    usage
    exit 1
    ;;
esac

mkdir -p "$(dirname "$TARGET")"
cp "$SKILL_SRC" "$TARGET"

echo "Installed DouFlow Skill to: $TARGET"
echo "Next: copy MCP config from DouFlow Desktop settings into your AI tool."
