#!/bin/bash
# claude-skills-kit updater
set -e

REPO_DIR="${CLAUDE_SKILLS_DIR:-$HOME/claude-skills-kit}"
COMMANDS_DIR="$HOME/.claude/commands"

if [ ! -d "$REPO_DIR/.git" ]; then
  echo "❌ $REPO_DIR 에 레포가 없습니다."
  echo "먼저 install.sh를 실행하세요:"
  echo "  curl -fsSL https://raw.githubusercontent.com/k1212gh/claude-skills-kit/main/install.sh | bash"
  exit 1
fi

echo "→ git pull..."
cd "$REPO_DIR" && git pull --ff-only

echo "→ 스킬 업데이트..."
mkdir -p "$COMMANDS_DIR"
for f in "$REPO_DIR/commands"/*.md; do
  cp "$f" "$COMMANDS_DIR/"
  echo "  ✓ $(basename "$f")"
done

echo ""
echo "✅ 업데이트 완료"
