#!/bin/bash

# Worktree 오류 강제 해결 스크립트
# 이 스크립트는 모든 가능한 방법을 시도하여 worktree 오류를 해결합니다.

set -e

echo "🔧 Worktree 오류 강제 해결 스크립트 시작..."
echo ""

# 1. Git 저장소 찾기
if [ -d ".git" ]; then
    GIT_ROOT="$(pwd)"
elif [ -f ".git" ]; then
    # Worktree인 경우
    GIT_ROOT="$(pwd)"
else
    # 상위 디렉토리에서 Git 저장소 찾기
    GIT_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi

if [ ! -d "$GIT_ROOT/.git" ] && [ ! -f "$GIT_ROOT/.git" ]; then
    echo "❌ 오류: Git 저장소를 찾을 수 없습니다."
    echo "프로젝트 루트 디렉토리에서 실행하세요."
    exit 1
fi

cd "$GIT_ROOT"
echo "✅ Git 저장소: $GIT_ROOT"

# 2. Git 상태 확인
echo "📋 Git 상태 확인 중..."
git status

# 3. 모든 변경사항 커밋
echo ""
echo "💾 변경사항 커밋 중..."
if [ -n "$(git status --porcelain)" ]; then
    git add -A
    git commit -m "fix: worktree 동기화 및 파일 구조 정리" || echo "⚠️  커밋할 변경사항이 없거나 이미 커밋됨"
else
    echo "✅ 변경사항 없음"
fi

# 4. Git index 완전히 재구성
echo ""
echo "🔄 Git index 완전히 재구성 중..."
rm -f .git/index
git reset HEAD
git read-tree HEAD
git checkout-index -a -f

# 5. Git 캐시 정리
echo ""
echo "🧹 Git 캐시 정리 중..."
git gc --prune=now

# 6. Worktree 수리
echo ""
echo "🔧 Worktree 수리 중..."
cd "$(git rev-parse --show-toplevel)/.."
if [ -f ".git/worktrees" ] || [ -d ".git/worktrees" ]; then
    git worktree repair 2>/dev/null || echo "⚠️  Worktree repair 실패 (정상일 수 있음)"
fi

# 7. 파일 경로 확인
echo ""
echo "📁 파일 경로 확인 중..."
cd "$(git rev-parse --show-toplevel)"
if [ -f "workflow/WORKFLOW.md" ]; then
    echo "✅ workflow/WORKFLOW.md 존재 확인"
    ls -la workflow/WORKFLOW.md
else
    echo "⚠️  workflow/WORKFLOW.md를 찾을 수 없습니다"
fi

# 8. Git 추적 파일 확인
echo ""
echo "🔍 Git 추적 파일 확인 중..."
if git ls-files | grep -q "workflow/WORKFLOW.md"; then
    echo "✅ workflow/WORKFLOW.md가 Git에서 추적 중입니다"
    git ls-files | grep "workflow/WORKFLOW.md"
else
    echo "❌ workflow/WORKFLOW.md가 Git에서 추적되지 않습니다"
    echo "파일을 추가합니다..."
    git add workflow/WORKFLOW.md
    git commit -m "fix: workflow/WORKFLOW.md 추가"
fi

# 9. Git 상태 최종 확인
echo ""
echo "📋 Git 상태 최종 확인..."
git status
git log --oneline -3

# 10. 결과 요약
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Worktree 오류 강제 해결 스크립트 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "⚠️  중요: Cursor를 완전히 재시작해야 합니다!"
echo ""
echo "다음 단계:"
echo "1. Cursor를 완전히 종료하세요 (⌘ + Q, 모든 창 닫기)"
echo "2. 터미널에서 다음 명령 실행:"
echo "   killall Cursor  # Mac에서 Cursor 프로세스 강제 종료"
echo "3. Cursor를 다시 시작하세요"
echo "4. 프로젝트를 다시 열어보세요"
echo ""
echo "문제가 계속되면:"
echo "1. Cursor 설정 파일 삭제 시도 (주의: 설정이 초기화됩니다)"
echo "2. Worktree를 완전히 재생성"
echo ""

