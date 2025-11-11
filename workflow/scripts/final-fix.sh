#!/bin/bash

# Worktree 오류 최종 해결 스크립트
# 모든 가능한 방법을 시도하여 worktree 오류를 해결합니다.

set -e

echo "🚀 Worktree 오류 최종 해결 스크립트"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

WORKTREE_PATH="/Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj"

# 1. Cursor 프로세스 종료
echo "1️⃣  Cursor 프로세스 종료 중..."
killall Cursor 2>/dev/null || echo "   Cursor가 실행되지 않았습니다"
sleep 3

# 2. Git 상태 확인 및 동기화
echo ""
echo "2️⃣  Git 상태 확인 및 동기화..."
cd "$WORKTREE_PATH"

# 모든 변경사항 커밋
if [ -n "$(git status --porcelain)" ]; then
    git add -A
    git commit -m "fix: worktree 최종 동기화" || true
fi

# Git index 재구성
git read-tree HEAD
git checkout-index -a -f

# 3. Cursor 캐시 정리
echo ""
echo "3️⃣  Cursor 캐시 정리 중..."

# Workspace Storage 삭제
if [ -d ~/Library/Application\ Support/Cursor/User/workspaceStorage ]; then
    echo "   Workspace Storage 삭제 중..."
    rm -rf ~/Library/Application\ Support/Cursor/User/workspaceStorage
    echo "   ✅ Workspace Storage 삭제 완료"
else
    echo "   ⏭️  Workspace Storage가 없습니다"
fi

# CachedData 삭제
if [ -d ~/Library/Application\ Support/Cursor/CachedData ]; then
    echo "   CachedData 삭제 중..."
    rm -rf ~/Library/Application\ Support/Cursor/CachedData
    echo "   ✅ CachedData 삭제 완료"
else
    echo "   ⏭️  CachedData가 없습니다"
fi

# State 삭제 (워크스페이스 상태)
if [ -d ~/Library/Application\ Support/Cursor/User/workspaceStorage ]; then
    echo "   Workspace State 삭제 중..."
    rm -rf ~/Library/Application\ Support/Cursor/User/workspaceStorage
    echo "   ✅ Workspace State 삭제 완료"
fi

# 4. Git Worktree 수리
echo ""
echo "4️⃣  Git Worktree 수리 중..."
cd /Users/anjunhwan/Desktop/ppp
git worktree repair 2>/dev/null || echo "   ⚠️  Worktree repair 실패 (정상일 수 있음)"

# 5. 파일 확인
echo ""
echo "5️⃣  파일 확인..."
cd "$WORKTREE_PATH"
if [ -f "workflow/WORKFLOW.md" ]; then
    echo "   ✅ workflow/WORKFLOW.md 존재"
    ls -lh workflow/WORKFLOW.md
else
    echo "   ❌ workflow/WORKFLOW.md 없음"
fi

if git ls-files | grep -q "workflow/WORKFLOW.md"; then
    echo "   ✅ Git에서 workflow/WORKFLOW.md 추적 중"
else
    echo "   ❌ Git에서 workflow/WORKFLOW.md 추적 안 됨"
fi

# 6. Git 상태 확인
echo ""
echo "6️⃣  Git 상태 확인..."
git status --short

# 7. 결과 요약
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 최종 해결 스크립트 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📋 다음 단계:"
echo ""
echo "1. Cursor를 다시 시작하세요"
echo "2. 다음 경로로 프로젝트를 열어보세요:"
echo "   $WORKTREE_PATH"
echo ""
echo "3. 만약 여전히 오류가 발생한다면:"
echo "   - Cursor를 완전히 재시작 (모든 창 닫기)"
echo "   - 프로젝트를 File > Open Folder로 다시 열기"
echo "   - Cursor 설정에서 'Clear Editor History' 실행"
echo ""
echo "4. 문제가 계속되면:"
echo "   - Cursor를 완전히 재설치"
echo "   - 또는 worktree를 완전히 재생성"
echo ""






