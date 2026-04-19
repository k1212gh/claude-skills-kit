# 🌐 글로벌 Claude Code 스킬

> 이 디렉토리의 스킬은 **모든 프로젝트에서 사용 가능**합니다.

Claude Code는 스킬을 아래 순서로 찾습니다:
1. `./.claude/commands/` (프로젝트 전용)
2. `~/.claude/commands/` (**이 디렉토리 — 글로벌**)

프로젝트 전용과 글로벌에 같은 이름 스킬이 있으면 프로젝트 전용이 우선합니다.

---

## 현재 설치된 글로벌 스킬

### 멀티 기기 개발 워크플로우

| 스킬 | 용도 | 사용 시점 |
|------|------|----------|
| `/handoff` | 작업 상태 저장 + 커밋 + 푸시 | 기기 이동 **전** |
| `/resume` | 이전 상태 읽기 + 요약 | 기기 이동 **후** |
| `/sync` | 환경 동기화 (pull + install + build) | 기기 이동 **후** |
| `/status` | 프로젝트 상태 한눈에 확인 | 수시 |
| `/env-check` | 환경 도구 점검 | **새 기기 첫 세팅** |
| `/todo` | TODO 목록 관리 | 수시 |

---

## 기기 이동 워크플로우

```
┌─ 기기 A ─────────────┐
│ 작업...              │
│ /handoff             │ ← 상태 저장 + push
└──────┬───────────────┘
       │ (git)
┌──────▼───────────────┐
│ 기기 B 도착           │
│ git clone (첫 세팅)   │
│ /env-check           │ ← 도구 확인
│ /sync                │ ← 환경 동기화
│ /resume              │ ← 상태 요약
│ 작업...              │
│ /handoff             │
└──────────────────────┘
```

---

## 다른 기기에서 이 스킬들을 사용하려면

### 방법 1: Git으로 동기화 (추천)

글로벌 스킬을 별도 레포로 관리:

```bash
# 처음 한 번 (스킬 레포 만들기)
cd ~/.claude/commands
git init
git add *.md
git commit -m "initial global skills"
gh repo create claude-skills --public --source=. --push

# 다른 기기에서
git clone https://github.com/<본인>/claude-skills ~/.claude/commands
```

이후 수정 시:
```bash
# 기기 A에서
cd ~/.claude/commands
git add *.md && git commit -m "update skills" && git push

# 기기 B에서
cd ~/.claude/commands && git pull
```

### 방법 2: 수동 복사 (간단)

새 기기에서:

```bash
# ~/.claude/commands 생성
mkdir -p ~/.claude/commands

# 아래 6개 파일을 복사
# handoff.md, resume.md, sync.md, status.md, env-check.md, todo.md
```

파일 내용은 이 디렉토리의 각 .md 파일 참조.

### 방법 3: 설치 스크립트 (한 줄)

아래 스크립트를 `install-skills.sh`로 저장하고 실행:

```bash
#!/bin/bash
mkdir -p ~/.claude/commands
# GitHub에서 직접 가져오기
curl -fsSL https://raw.githubusercontent.com/<본인>/claude-skills/main/handoff.md -o ~/.claude/commands/handoff.md
curl -fsSL https://raw.githubusercontent.com/<본인>/claude-skills/main/resume.md -o ~/.claude/commands/resume.md
# ... 나머지 파일들
echo "✅ 스킬 설치 완료"
```

---

## 프로젝트별 전용 스킬

공통이 아닌 **특정 프로젝트 전용 스킬**은 프로젝트 디렉토리에 두세요:

```
내_프로젝트/
└── .claude/commands/
    ├── blog.md        ← 이 프로젝트 전용
    ├── deploy.md      ← 이 프로젝트 전용
    └── explore.md     ← 이 프로젝트 전용 (예: APK 분석)
```

**팀과 공유하고 싶으면 프로젝트 `.claude/commands/`에**, **본인 모든 프로젝트에서 쓰고 싶으면 `~/.claude/commands/`에** 두면 됩니다.

---

## 신규 스킬 추가 방법

1. `~/.claude/commands/my-skill.md` 파일 생성
2. Markdown으로 프롬프트 작성:
   ```markdown
   # 내 스킬 (/my-skill)

   ## 절차
   1. ...
   2. ...

   ## 출력 형식
   ...
   ```
3. Claude Code에서 `/my-skill` 호출하면 이 마크다운 내용이 프롬프트로 주입됨

---

## Claude Code 공식 문서

- https://code.claude.com/docs/en/slash-commands.md
- 스킬 우선순위, 파라미터, frontmatter 등 상세 정보
