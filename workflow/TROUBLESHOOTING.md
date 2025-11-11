# Worktree 오류 해결 가이드

## 문제: Worktree 오류

```
Failed to apply worktree to current branch:
파일 '/Users/.../WORKFLOW.md'을(를) 확인할 수 없습니다.
```

## 원인

Cursor worktree가 파일 이동 전 경로를 참조하고 있어 발생하는 문제입니다.

**근본 원인**:

1. 파일을 Git 없이 파일 시스템에서 직접 이동
2. 파일 이동 후 커밋하지 않음
3. Cursor의 worktree 캐시가 이전 경로를 참조
4. Git index와 실제 파일 위치 불일치

## 해결 방법

### 🚀 방법 1: 자동 해결 스크립트 사용 (권장)

가장 빠르고 안전한 방법:

```bash
# Worktree 오류 자동 해결 스크립트 실행
./workflow/scripts/fix-worktree.sh
```

이 스크립트는 다음을 자동으로 수행합니다:

1. Git 상태 확인
2. 변경사항 스테이징 및 커밋
3. Git index 새로고침
4. 파일 경로 확인
5. Cursor 재시작 안내

### 방법 2: Cursor 재시작 (가장 간단)

1. **Cursor 완전 종료**

   - Mac: `⌘ + Q` (Command + Q)
   - Windows/Linux: `Alt + F4` 또는 메뉴에서 종료

2. **Cursor 다시 시작**
   - Cursor를 다시 열면 최신 Git 상태를 인식합니다

### 방법 3: Git 상태 확인 및 커밋

변경사항이 커밋되지 않은 경우:

```bash
# 1. Git 상태 확인
git status

# 2. 모든 변경사항 스테이징
git add -A

# 3. 커밋
git commit -m "refactor: 워크플로우 문서를 workflow/ 폴더로 정리"

# 4. Git index 새로고침
git read-tree HEAD

# 5. Cursor 재시작
```

### 방법 4: Git 상태 강제 새로고침

```bash
# 1. Git 상태 확인
git status

# 2. Git index 새로고침
git read-tree HEAD

# 3. Git 캐시 정리 (필요시)
git gc --prune=now

# 4. Worktree 수리 (필요시)
git worktree repair

# 5. Cursor 재시작
```

### 방법 5: Worktree 메타데이터 확인

```bash
# 1. 현재 브랜치 확인
git branch -vv

# 2. 최신 커밋 확인
git log --oneline -3

# 3. 파일 경로 확인
git ls-files | grep WORKFLOW

# 4. Git 추적 파일 확인
git ls-files workflow/

# 5. 파일 존재 확인
ls -la workflow/WORKFLOW.md
```

### 방법 6: Worktree 재설정

1. **Cursor에서 worktree 닫기**

   - File > Close Folder

2. **프로젝트 다시 열기**

   - File > Open Folder
   - 프로젝트 폴더 선택

3. **Git 상태 동기화**
   - Cursor가 자동으로 최신 상태를 인식합니다

## 예방 방법

### 🛡️ 1. 파일 이동 시 Git 사용 (가장 중요)

파일을 이동할 때는 **반드시** Git을 사용하세요:

```bash
# ✅ 올바른 방법 1: Git mv 사용
git mv WORKFLOW.md workflow/WORKFLOW.md
git commit -m "move: WORKFLOW.md를 workflow/로 이동"
git read-tree HEAD

# ✅ 올바른 방법 2: 안전한 파일 이동 스크립트 사용
./workflow/scripts/move-file-safe.sh WORKFLOW.md workflow/WORKFLOW.md

# ❌ 잘못된 방법 (파일 시스템에서 직접 이동 - 절대 하지 마세요!)
mv WORKFLOW.md workflow/WORKFLOW.md
```

### 2. 변경사항 즉시 커밋

파일 이동 후 즉시 커밋:

```bash
# 파일 이동 후
git add -A
git commit -m "refactor: 파일 구조 변경"

# Git index 새로고침
git read-tree HEAD
```

### 3. Cursor 재시작

파일 구조 변경 후 Cursor 재시작:

- 변경사항이 Git에 반영되면 Cursor를 재시작하여 최신 상태 인식
- 재시작 전에 모든 변경사항을 커밋하세요

### 4. .cursorrules 파일 활용

프로젝트 루트의 `.cursorrules` 파일에 파일 이동 규칙이 정의되어 있습니다.
Cursor AI가 파일을 이동할 때 자동으로 Git을 사용하도록 안내합니다.

### 5. 자동화 스크립트 사용

파일 이동이 필요한 경우, 항상 안전한 파일 이동 스크립트를 사용하세요:

```bash
# 안전한 파일 이동
./workflow/scripts/move-file-safe.sh <원본경로> <대상경로>
```

이 스크립트는 다음을 자동으로 수행합니다:

1. Git을 사용한 파일 이동
2. 변경사항 커밋
3. Git index 새로고침
4. Cursor 재시작 안내

## 확인 체크리스트

문제 해결 후 확인:

- [ ] Git 상태가 clean인가? (`git status`)
- [ ] 파일이 올바른 위치에 있는가? (`ls workflow/`)
- [ ] Git에 파일이 추적되고 있는가? (`git ls-files workflow/`)
- [ ] Cursor가 재시작되었는가?
- [ ] Worktree 오류가 사라졌는가?

## 추가 도움말

문제가 계속되면:

1. **Git 상태 확인**

   ```bash
   git status
   git log --oneline -5
   ```

2. **파일 위치 확인**

   ```bash
   find . -name "WORKFLOW.md"
   git ls-files | grep WORKFLOW
   ```

3. **Cursor 로그 확인**

   - Cursor > Help > Toggle Developer Tools
   - Console에서 오류 메시지 확인

4. **Worktree 재생성**
   - Cursor에서 worktree를 완전히 닫고 다시 열기

## 참고 자료

- [워크플로우 문서](./WORKFLOW.md)
- [자동화 권한 설정](./AUTOMATION.md)
- [빠른 시작 가이드](./QUICK_START.md)
