# Worktree 오류 빠른 해결 가이드

여전히 오류가 발생하는 경우 다음 단계를 순서대로 시도하세요.

## ⚡ 최종 해결 스크립트 (가장 빠름)

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
./workflow/scripts/final-fix.sh
```

이 스크립트는 다음을 자동으로 수행합니다:
1. Cursor 프로세스 종료
2. Git 상태 동기화
3. Cursor 캐시 완전 삭제
4. Git Worktree 수리
5. 파일 확인

## 🚀 빠른 해결 (5분 이내)

### 1단계: Cursor 완전 종료

```bash
# 터미널에서 실행
killall Cursor
```

또는:
- Mac: `⌘ + Q` (모든 Cursor 창 닫기)
- Activity Monitor에서 Cursor 프로세스 종료 확인

### 2단계: Git 상태 확인 및 동기화

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# Git 상태 확인
git status

# 모든 변경사항 커밋 (있는 경우)
git add -A
git commit -m "fix: worktree 동기화"

# Git index 재구성
git read-tree HEAD
git checkout-index -a -f
```

### 3단계: Cursor 캐시 정리

```bash
# Workspace Storage 삭제 (워크스페이스 설정 초기화됨)
rm -rf ~/Library/Application\ Support/Cursor/User/workspaceStorage

# CachedData 삭제
rm -rf ~/Library/Application\ Support/Cursor/CachedData
```

### 4단계: Cursor 재시작

1. Cursor를 다시 시작
2. 프로젝트를 다시 열기: `/Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj`
3. 오류가 해결되었는지 확인

## 🔧 그래도 안 되면 (10분 이내)

### 방법 A: Git Worktree 수리

```bash
# 메인 저장소에서 실행
cd /Users/anjunhwan/Desktop/ppp

# Worktree 수리
git worktree repair

# Worktree 상태 확인
git worktree list
```

### 방법 B: Worktree 재등록

```bash
# 메인 저장소에서 실행
cd /Users/anjunhwan/Desktop/ppp

# 현재 worktree 제거 (주의: 파일은 삭제되지 않음)
git worktree remove /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj --force

# Worktree 재생성
git worktree add /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj feat-basic-workflow-j3Zwj

# Cursor 재시작
```

### 방법 C: 자동 스크립트 사용

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# Cursor 캐시 정리 스크립트
./workflow/scripts/clear-cursor-cache.sh
```

## 🚨 최후의 수단 (15분 이내)

### Worktree 완전 재생성

```bash
# 1. 현재 worktree 백업
cp -r /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj.backup

# 2. 메인 저장소에서 worktree 제거
cd /Users/anjunhwan/Desktop/ppp
git worktree remove /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj --force

# 3. Worktree 디렉토리 삭제
rm -rf /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# 4. Worktree 재생성
git worktree add /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj feat-basic-workflow-j3Zwj

# 5. Cursor 재시작
```

## ✅ 확인 사항

해결 후 다음을 확인하세요:

- [ ] Git 상태가 clean인가? (`git status`)
- [ ] 파일이 올바른 위치에 있는가? (`ls workflow/WORKFLOW.md`)
- [ ] Git에서 파일을 추적하고 있는가? (`git ls-files workflow/WORKFLOW.md`)
- [ ] Cursor가 재시작되었는가?
- [ ] Worktree 오류가 사라졌는가?

## 📞 문제가 계속되면

1. **에러 메시지 전체 복사**: 정확한 오류 메시지를 확인
2. **Git 상태 확인**: `git status`, `git log --oneline -5`
3. **파일 위치 확인**: `find . -name "WORKFLOW.md"`
4. **Cursor 로그 확인**: Cursor > Help > Toggle Developer Tools > Console

## 📚 관련 문서

- [Cursor 캐시 정리 가이드](./CURSOR_CACHE_FIX.md)
- [Worktree 오류 해결 가이드](./TROUBLESHOOTING.md)
- [Worktree 오류 근본 해결 가이드](./WORKTREE_FIX_GUIDE.md)

---

**마지막 업데이트**: 2025-11-11


