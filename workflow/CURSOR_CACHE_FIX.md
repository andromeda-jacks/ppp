# Cursor 캐시 정리 및 Worktree 오류 해결 가이드

이 문서는 Cursor의 내부 캐시를 정리하여 Worktree 오류를 해결하는 방법을 설명합니다.

## 🔍 문제 원인

Cursor가 내부적으로 worktree 정보를 캐시하고 있어, 파일 이동 후에도 이전 경로를 참조할 수 있습니다.

**주요 원인**:
1. Cursor의 workspace storage 캐시
2. Cursor의 Git 인덱스 캐시
3. Cursor의 파일 시스템 감시 캐시
4. Git worktree 메타데이터 불일치

## ✅ 해결 방법

### 방법 1: 강제 해결 스크립트 사용 (권장)

```bash
# Worktree 오류 강제 해결
./workflow/scripts/force-fix-worktree.sh
```

이 스크립트는 다음을 수행합니다:
1. 모든 변경사항 커밋
2. Git index 완전히 재구성
3. Git 캐시 정리
4. Worktree 수리
5. 파일 경로 확인

### 방법 2: Cursor 캐시 수동 정리

#### 2.1 Cursor 완전 종료

```bash
# Mac에서 Cursor 프로세스 강제 종료
killall Cursor

# 또는 Activity Monitor에서 Cursor 프로세스 종료
```

#### 2.2 Cursor 설정 디렉토리 확인

```bash
# Cursor 설정 디렉토리 위치 (Mac)
~/Library/Application Support/Cursor

# Windows
%APPDATA%\Cursor

# Linux
~/.config/Cursor
```

#### 2.3 Workspace Storage 삭제

```bash
# Mac
rm -rf ~/Library/Application Support/Cursor/User/workspaceStorage

# Windows
rmdir /s "%APPDATA%\Cursor\User\workspaceStorage"

# Linux
rm -rf ~/.config/Cursor/User/workspaceStorage
```

**⚠️ 주의**: 이 작업은 워크스페이스 설정을 초기화할 수 있습니다.

#### 2.4 CachedData 삭제

```bash
# Mac
rm -rf ~/Library/Application Support/Cursor/CachedData

# Windows
rmdir /s "%APPDATA%\Cursor\CachedData"

# Linux
rm -rf ~/.config/Cursor/CachedData
```

### 방법 3: 자동 캐시 정리 스크립트 사용

```bash
# Cursor 캐시 자동 정리
./workflow/scripts/clear-cursor-cache.sh
```

이 스크립트는 다음을 수행합니다:
1. Cursor 프로세스 확인 및 종료
2. Cursor 설정 디렉토리 확인
3. Workspace Storage 삭제 (선택적)
4. CachedData 삭제 (선택적)
5. Git 상태 동기화

### 방법 4: Git Worktree 완전 재생성

```bash
# 1. 현재 worktree 확인
cd /Users/anjunhwan/Desktop/ppp
git worktree list

# 2. Worktree 제거
git worktree remove /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# 3. Worktree 재생성
git worktree add /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj feat-basic-workflow-j3Zwj

# 4. Cursor 재시작
```

### 방법 5: Cursor 완전 재설치 (최후의 수단)

```bash
# 1. Cursor 완전 종료
killall Cursor

# 2. Cursor 설정 디렉토리 백업
mv ~/Library/Application\ Support/Cursor ~/Library/Application\ Support/Cursor.backup

# 3. Cursor 재설치
# Cursor 공식 웹사이트에서 최신 버전 다운로드 및 설치

# 4. Cursor 재시작
```

## 🔧 단계별 해결 프로세스

### 1단계: Git 상태 확인 및 동기화

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# Git 상태 확인
git status

# 모든 변경사항 커밋
git add -A
git commit -m "fix: worktree 동기화"

# Git index 재구성
git read-tree HEAD
git checkout-index -a -f
```

### 2단계: Cursor 종료

```bash
# Cursor 프로세스 종료
killall Cursor

# 프로세스가 완전히 종료될 때까지 대기 (약 5초)
sleep 5
```

### 3단계: Cursor 캐시 정리

```bash
# 자동 스크립트 사용
./workflow/scripts/clear-cursor-cache.sh

# 또는 수동 정리
rm -rf ~/Library/Application\ Support/Cursor/User/workspaceStorage
rm -rf ~/Library/Application\ Support/Cursor/CachedData
```

### 4단계: Git Worktree 수리

```bash
# 메인 저장소에서 worktree 수리
cd /Users/anjunhwan/Desktop/ppp
git worktree repair

# Worktree 상태 확인
git worktree list
```

### 5단계: Cursor 재시작

1. Cursor를 다시 시작
2. 프로젝트를 다시 열기
3. Worktree 오류가 해결되었는지 확인

## 🛡️ 예방 방법

### 1. 파일 이동 시 Git 사용

```bash
# ✅ 올바른 방법
git mv <원본경로> <대상경로>
git commit -m "move: 파일 이동"
git read-tree HEAD

# ❌ 잘못된 방법
mv <원본경로> <대상경로>
```

### 2. 변경사항 즉시 커밋

```bash
# 파일 이동 후 즉시 커밋
git add -A
git commit -m "refactor: 파일 구조 변경"
git read-tree HEAD
```

### 3. 정기적인 캐시 정리

```bash
# 주기적으로 Cursor 캐시 정리 (예: 주 1회)
./workflow/scripts/clear-cursor-cache.sh
```

### 4. Cursor 재시작

파일 구조 변경 후 Cursor를 재시작하여 최신 상태를 인식하도록 합니다.

## 📝 체크리스트

문제 해결 후 확인:

- [ ] Git 상태가 clean인가? (`git status`)
- [ ] 파일이 올바른 위치에 있는가? (`ls workflow/WORKFLOW.md`)
- [ ] Git에서 파일을 추적하고 있는가? (`git ls-files workflow/WORKFLOW.md`)
- [ ] Cursor가 재시작되었는가?
- [ ] Cursor 캐시가 정리되었는가?
- [ ] Worktree 오류가 사라졌는가?

## 🚨 문제가 계속될 경우

1. **Git Worktree 재생성**: Worktree를 완전히 제거하고 재생성
2. **Cursor 재설치**: Cursor를 완전히 재설치
3. **Git 저장소 재생성**: Git 저장소를 새로 초기화 (최후의 수단)

## 📚 관련 문서

- [Worktree 오류 해결 가이드](./TROUBLESHOOTING.md)
- [Worktree 오류 근본 해결 가이드](./WORKTREE_FIX_GUIDE.md)
- [경로 참조 해결 가이드](./PATH_REFERENCE.md)
- [작업 히스토리](./HISTORY.md)

## 💡 팁

1. **정기적인 캐시 정리**: 주기적으로 Cursor 캐시를 정리하여 문제를 예방
2. **Git 사용**: 파일 이동 시 항상 Git을 사용
3. **즉시 커밋**: 변경사항을 즉시 커밋하여 동기화
4. **Cursor 재시작**: 파일 구조 변경 후 Cursor 재시작
5. **백업**: 중요한 설정을 백업하여 문제 발생 시 복구

---

**마지막 업데이트**: 2025-11-11  
**다음 검토 예정일**: 문제 발생 시 즉시 업데이트







