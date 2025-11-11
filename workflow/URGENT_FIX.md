# 🚨 Worktree 오류 긴급 해결 가이드

**문제**: Cursor가 이전 경로(`./WORKFLOW.md`)를 캐시하여 오류 발생

**원인**: Cursor의 Workspace Storage에 이전 경로 정보가 저장되어 있음

## ⚡ 즉시 해결 방법

### 방법 1: 자동 스크립트 실행 (권장)

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
./workflow/scripts/final-fix.sh
```

### 방법 2: 수동 해결 (5분)

#### 1단계: Cursor 완전 종료

```bash
# 터미널에서 실행
killall -9 Cursor
```

**중요**: 모든 Cursor 창을 닫고 프로세스가 완전히 종료되었는지 확인하세요.

#### 2단계: Cursor Workspace Storage 삭제 (가장 중요!)

```bash
# Workspace Storage 완전 삭제
rm -rf ~/Library/Application\ Support/Cursor/User/workspaceStorage
```

**⚠️ 주의**: 이 작업은 워크스페이스 설정을 초기화합니다. 하지만 이것이 오류를 해결하는 유일한 방법입니다.

#### 3단계: Cursor CachedData 삭제

```bash
# CachedData 삭제
rm -rf ~/Library/Application\ Support/Cursor/CachedData
```

#### 4단계: Git 상태 동기화

```bash
cd /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj

# 모든 변경사항 커밋
git add -A
git commit -m "fix: worktree 최종 동기화" || echo "변경사항 없음"

# Git index 재구성
git read-tree HEAD
git checkout-index -a -f
```

#### 5단계: Cursor 재시작

1. **Cursor를 다시 시작하세요**
2. **File > Open Folder**로 다음 경로를 열어보세요:
   ```
   /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj
   ```
3. **Cursor가 프로젝트를 새로 인식하도록 기다리세요** (약 10초)

## 🔍 문제 원인 상세

Cursor의 Workspace Storage에 다음 파일들이 이전 경로를 참조하고 있습니다:

- `embeddable_files.txt`: `WORKFLOW.md` 참조
- `high_level_folder_description.txt`: `./WORKFLOW.md` 경로 포함

이러한 캐시 파일들이 Cursor가 이전 경로를 계속 참조하도록 만듭니다.

## ✅ 해결 확인

해결 후 다음을 확인하세요:

- [ ] Cursor가 프로젝트를 정상적으로 열었는가?
- [ ] Worktree 오류가 사라졌는가?
- [ ] `workflow/WORKFLOW.md` 파일이 보이는가?
- [ ] 파일을 정상적으로 열 수 있는가?

## 🚨 문제가 계속되면

1. **Cursor를 완전히 재설치**
   - Cursor를 완전히 삭제하고 재설치
   - 설정 파일도 완전히 삭제

2. **Worktree 완전 재생성**
   ```bash
   # 메인 저장소에서 실행
   cd /Users/anjunhwan/Desktop/ppp
   git worktree remove /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj --force
   git worktree add /Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj feat-basic-workflow-j3Zwj
   ```

3. **Git 저장소 재초기화** (최후의 수단)
   - 모든 변경사항을 백업
   - Git 저장소를 새로 초기화

## 📚 관련 문서

- [빠른 해결 가이드](./QUICK_FIX.md)
- [Cursor 캐시 정리 가이드](./CURSOR_CACHE_FIX.md)
- [Worktree 오류 해결 가이드](./TROUBLESHOOTING.md)
- [Worktree 오류 근본 해결 가이드](./WORKTREE_FIX_GUIDE.md)

---

**마지막 업데이트**: 2025-11-11  
**우선순위**: 🚨 긴급






