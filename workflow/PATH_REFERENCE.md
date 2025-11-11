# Cursor Worktree 경로 참조 해결 가이드

## 문제: Cursor가 이전 파일 경로를 참조함

Cursor worktree가 파일 이동 전 경로(`WORKFLOW.md`)를 계속 참조하는 문제입니다.

## 경로 참조 위치

Cursor는 다음 위치에서 파일 경로를 읽어옵니다:

### 1. Git Index 파일

```
/Users/anjunhwan/Desktop/ppp/.git/worktrees/j3Zwj/index
```

- **위치**: 메인 프로젝트의 `.git/worktrees/j3Zwj/index`
- **역할**: 현재 스테이징된 파일들의 경로 정보 저장
- **문제**: 이전 경로 정보가 캐시되어 있을 수 있음

### 2. Git HEAD 커밋

```
/Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj/.git -> /Users/anjunhwan/Desktop/ppp/.git/worktrees/j3Zwj
```

- **위치**: Git worktree의 HEAD 참조
- **역할**: 현재 브랜치의 최신 커밋 정보
- **상태**: ✅ 올바르게 업데이트됨 (workflow/WORKFLOW.md)

### 3. Cursor 내부 캐시

- **위치**: Cursor의 내부 메모리/캐시
- **역할**: 파일 경로 및 상태 캐싱
- **문제**: 이전 상태가 캐시되어 있을 수 있음

## 해결 방법

### 방법 1: Git Index 새로고침 (권장)

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# Git index를 HEAD 상태로 재구성
git read-tree HEAD

# 또는 전체 재설정
git reset --hard HEAD

# 상태 확인
git status
git ls-files | grep WORKFLOW
```

### 방법 2: Git Index 파일 삭제 후 재생성

```bash
# 1. Git index 파일 백업 (선택사항)
cp /Users/anjunhwan/Desktop/ppp/.git/worktrees/j3Zwj/index /tmp/index.backup

# 2. Git index 재생성
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
rm .git/index  # worktree이므로 실제 경로는 다를 수 있음
git reset HEAD

# 3. 상태 확인
git status
```

### 방법 3: Cursor 완전 재시작

1. **Cursor 완전 종료**

   ```bash
   # Mac
   killall Cursor

   # 또는 UI에서
   # Cursor > Quit (⌘ + Q)
   ```

2. **Git 상태 확인**

   ```bash
   cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
   git status
   git ls-files | grep WORKFLOW
   ```

3. **Cursor 다시 시작**
   - Cursor를 다시 열면 최신 Git 상태를 인식합니다

### 방법 4: Git Worktree 재등록

```bash
# 1. Worktree 제거 (주의: 데이터는 유지됨)
cd /Users/anjunhwan/Desktop/ppp
git worktree remove /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# 2. Worktree 재추가
git worktree add /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj feat-basic-workflow-j3Zwj

# 3. 상태 확인
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
git status
```

## 확인 명령어

### 현재 상태 확인

```bash
# 1. Git 상태
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
git status

# 2. 파일 경로 확인
git ls-files | grep -i workflow

# 3. HEAD 커밋의 파일 확인
git ls-tree -r HEAD --name-only | grep -i workflow

# 4. Git index 확인
git ls-files --stage | grep -i workflow

# 5. Worktree 정보 확인
git worktree list
```

### 예상 결과

올바른 상태에서는 다음이 표시되어야 합니다:

```bash
$ git ls-files | grep -i workflow
workflow/WORKFLOW.md
workflow/.cursorrules
workflow/MODEL_SETUP.md
workflow/AUTOMATION.md
workflow/QUICK_START.md
workflow/README.md
workflow/TROUBLESHOOTING.md
```

## 문제 진단

### 1. Git Index 상태 확인

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# Index에 등록된 파일 확인
git ls-files --stage | grep WORKFLOW

# Index와 HEAD 비교
git diff --cached --name-only
git diff HEAD --name-only
```

### 2. Worktree 메타데이터 확인

```bash
# Worktree gitdir 확인
cat /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj/.git

# Worktree HEAD 확인
cat /Users/anjunhwan/Desktop/ppp/.git/worktrees/j3Zwj/HEAD

# Worktree index 확인
ls -la /Users/anjunhwan/Desktop/ppp/.git/worktrees/j3Zwj/index
```

### 3. Cursor 캐시 확인

Cursor의 캐시는 다음 위치에 있을 수 있습니다:

- `~/.cursor/` (사용자 설정 디렉토리)
- `~/.config/cursor/` (설정 디렉토리)
- 프로젝트 내 `.cursor/` (프로젝트별 캐시)

## 근본 원인

1. **Git Index 캐시**: Git index 파일이 이전 상태를 유지
2. **Cursor 캐시**: Cursor가 파일 경로를 메모리에 캐싱
3. **Worktree 동기화**: Worktree 메타데이터와 실제 파일 상태 불일치

## 예방 방법

### 1. 파일 이동 시 Git 사용

```bash
# 올바른 방법
git mv WORKFLOW.md workflow/WORKFLOW.md
git commit -m "move: WORKFLOW.md를 workflow/로 이동"

# 잘못된 방법
mv WORKFLOW.md workflow/WORKFLOW.md
git add workflow/WORKFLOW.md
git rm WORKFLOW.md
```

### 2. 변경사항 즉시 커밋

```bash
# 파일 이동 후 즉시 커밋
git add -A
git commit -m "refactor: 파일 구조 변경"

# Cursor 재시작
```

### 3. 정기적인 동기화

```bash
# Git 상태 확인
git status

# Index 새로고침 (필요시)
git read-tree HEAD

# Cursor 재시작
```

## 참고 자료

- [워크플로우 문서](./WORKFLOW.md)
- [문제 해결 가이드](./TROUBLESHOOTING.md)
- [자동화 권한 설정](./AUTOMATION.md)
- [Git Worktree 문서](https://git-scm.com/docs/git-worktree)







