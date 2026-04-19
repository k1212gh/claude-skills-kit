# 🌐 claude-skills-kit

> 여러 기기를 오가며 개발할 때 Claude Code 작업 흐름을 관리하는 글로벌 스킬 모음

한 기기에서 작업 → `/handoff` → 다른 기기에서 `/resume` → 이어서 작업.

---

## 설치

### 방법 1: 원클릭 설치 (권장)

```bash
curl -fsSL https://raw.githubusercontent.com/k1212gh/claude-skills-kit/main/install.sh | bash
```

### 방법 2: Git clone + 수동 설치

```bash
git clone https://github.com/k1212gh/claude-skills-kit ~/claude-skills-kit
cp ~/claude-skills-kit/commands/*.md ~/.claude/commands/
```

### 방법 3: 심링크 (업데이트 즉시 반영)

```bash
git clone https://github.com/k1212gh/claude-skills-kit ~/claude-skills-kit
mkdir -p ~/.claude
ln -sf ~/claude-skills-kit/commands ~/.claude/commands
```

## 업데이트

```bash
./update.sh
# 또는
cd ~/claude-skills-kit && git pull && cp commands/*.md ~/.claude/commands/
```

---

## 스킬 카탈로그

| 스킬 | 용도 | 사용 시점 |
|------|------|----------|
| `/handoff` | 작업 상태 저장 + 커밋 + 푸시 | 기기 이동 **전** |
| `/resume` | 이전 상태 읽기 + 요약 | 기기 이동 **후** |
| `/sync` | 환경 동기화 (pull + install + build) | 기기 이동 **후** |
| `/status` | 프로젝트 상태 한눈에 확인 | 수시 |
| `/env-check` | 환경 도구 점검 | **새 기기 첫 세팅** |
| `/todo` | TODO 목록 관리 | 수시 |

---

## 워크플로우

```
┌─ 기기 A ─────────────┐
│ 작업...              │
│ /handoff             │ → 상태 저장 + push
└──────┬───────────────┘
       │
┌──────▼───────────────┐
│ 기기 B 도착           │
│ /env-check           │ → 도구 확인 (첫 세팅만)
│ /sync                │ → 환경 동기화
│ /resume              │ → 상태 요약
│ 작업...              │
└──────────────────────┘
```

---

## 구조

```
claude-skills-kit/
├── README.md           ← 이 파일
├── install.sh          ← 원클릭 설치 스크립트
├── update.sh           ← 업데이트 스크립트
└── commands/           ← Claude Code 스킬 (글로벌 배포)
    ├── README.md       ← 스킬 상세 사용 가이드
    ├── handoff.md
    ├── resume.md
    ├── sync.md
    ├── status.md
    ├── env-check.md
    └── todo.md
```

Claude Code는 이 스킬을 아래 위치에서 찾습니다:
1. `./.claude/commands/` (프로젝트 전용, 우선순위 높음)
2. `~/.claude/commands/` (글로벌 — 이 키트가 설치되는 곳)

---

## 스킬 추가하기

새 스킬을 기여하려면:

1. `commands/my-skill.md` 파일 생성
2. 마크다운으로 프롬프트 작성 (첫 줄에 `# 스킬명 (/my-skill)`)
3. PR 또는 직접 커밋 → push
4. 다른 기기에서 `./update.sh` 실행하면 반영

---

## License

MIT
