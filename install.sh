#!/bin/bash
# claude-skills-kit installer
# Usage: curl -fsSL https://raw.githubusercontent.com/k1212gh/claude-skills-kit/main/install.sh | bash
set -e

REPO_URL="https://github.com/k1212gh/claude-skills-kit"
REPO_DIR="${CLAUDE_SKILLS_DIR:-$HOME/claude-skills-kit}"
COMMANDS_DIR="$HOME/.claude/commands"

echo "🌐 claude-skills-kit installer"
echo ""

# 1. Clone or pull
if [ -d "$REPO_DIR/.git" ]; then
  echo "→ 기존 설치 발견 — 업데이트 중..."
  cd "$REPO_DIR" && git pull --ff-only
else
  echo "→ 레포 클론 중... ($REPO_DIR)"
  git clone "$REPO_URL" "$REPO_DIR"
fi

# 2. Create commands dir
mkdir -p "$COMMANDS_DIR"

# 3. Copy skills
echo "→ 스킬을 $COMMANDS_DIR 로 복사..."
for f in "$REPO_DIR/commands"/*.md; do
  cp "$f" "$COMMANDS_DIR/"
  echo "  ✓ $(basename "$f")"
done

echo ""
echo "✅ 설치 완료!"
echo ""
echo "Claude Code에서 다음 스킬을 사용할 수 있습니다:"
echo "  /handoff   — 작업 상태 저장"
echo "  /resume    — 다른 기기에서 이어받기"
echo "  /sync      — 환경 동기화"
echo "  /status    — 프로젝트 상태 확인"
echo "  /env-check — 환경 점검"
echo "  /todo      — TODO 목록"
echo ""
echo "업데이트: $REPO_DIR/update.sh"
