#!/bin/bash

# Worktree 동기화 스크립트
# Worktree와 메인 저장소를 동기화하여 오류를 해결합니다.

set -e

echo "🔄 Worktree 동기화 스크립트 시작..."
echo ""

# 1. 현재 worktree 경로 확인
WORKTREE_PATH="/Users/anjunhwan/.cursor/worktrees/ppp/j3Zwj"
MAIN_REPO_PATH="/Users/anjunhwan/Desktop/ppp"

if [ ! -d "$WORKTREE_PATH" ]; then
    echo "❌ 오류: Worktree 경로를 찾을 수 없습니다: $WORKTREE_PATH"
    exit 1
fi

if [ ! -d "$MAIN_REPO_PATH" ]; then
    echo "❌ 오류: 메인 저장소 경로를 찾을 수 없습니다: $MAIN_REPO_PATH"
    exit 1
fi

# 2. Worktree에서 모든 변경사항 커밋
echo "📦 Worktree에서 변경사항 커밋 중..."
cd "$WORKTREE_PATH"

if [ -n "$(git status --porcelain)" ]; then
    git add -A
    git commit -m "fix: worktree 동기화 및 파일 구조 정리" || echo "⚠️  커밋할 변경사항이 없거나 이미 커밋됨"
else
    echo "✅ 변경사항 없음"
fi

# 3. 브랜치 정보 확인
BRANCH_NAME=$(git rev-parse --abbrev-ref HEAD)
echo "✅ 현재 브랜치: $BRANCH_NAME"

# 4. 메인 저장소에서 브랜치 업데이트
echo ""
echo "🔄 메인 저장소에서 브랜치 업데이트 중..."
cd "$MAIN_REPO_PATH"

# Worktree의 변경사항을 메인 저장소로 가져오기
git fetch "$WORKTREE_PATH" "$BRANCH_NAME:$BRANCH_NAME" 2>/dev/null || {
    echo "⚠️  Fetch 실패, 대안 방법 시도..."
    cd "$WORKTREE_PATH"
    git push "$MAIN_REPO_PATH" "$BRANCH_NAME:$BRANCH_NAME" 2>/dev/null || {
        echo "⚠️  Push 실패, 수동 동기화 필요"
    }
}

# 5. 브랜치에 파일이 있는지 확인
echo ""
echo "🔍 브랜치에 파일 확인 중..."
if git show "$BRANCH_NAME:workflow/WORKFLOW.md" > /dev/null 2>&1; then
    echo "✅ $BRANCH_NAME 브랜치에 workflow/WORKFLOW.md 존재"
else
    echo "❌ $BRANCH_NAME 브랜치에 workflow/WORKFLOW.md 없음"
    echo "⚠️  브랜치를 수동으로 확인해야 합니다"
fi

# 6. Worktree index 새로고침
echo ""
echo "🔄 Worktree index 새로고침 중..."
cd "$WORKTREE_PATH"
git read-tree HEAD
git checkout-index -a -f

# 7. Git 상태 확인
echo ""
echo "📋 Git 상태 확인..."
git status --short

# 8. 결과 요약
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Worktree 동기화 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "다음 단계:"
echo "1. Cursor를 완전히 종료하세요 (⌘ + Q)"
echo "2. Cursor 캐시를 정리하세요:"
echo "   rm -rf ~/Library/Application\\ Support/Cursor/User/workspaceStorage"
echo "3. Cursor를 다시 시작하세요"
echo "4. 프로젝트를 다시 열어보세요"
echo ""






