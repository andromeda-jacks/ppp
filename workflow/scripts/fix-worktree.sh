#!/bin/bash

# Worktree 오류 자동 해결 스크립트
# 사용법: ./fix-worktree.sh

set -e

echo "🔧 Worktree 오류 해결 스크립트 시작..."
echo ""

# 1. 현재 디렉토리 확인
if [ ! -d ".git" ]; then
    echo "❌ 오류: Git 저장소가 아닙니다."
    exit 1
fi

# 2. Git 상태 확인
echo "📋 Git 상태 확인 중..."
git status

# 3. 변경사항이 있으면 스테이징
if [ -n "$(git status --porcelain)" ]; then
    echo ""
    echo "📦 변경사항 스테이징 중..."
    git add -A
    echo "✅ 변경사항 스테이징 완료"
else
    echo "✅ 변경사항 없음"
fi

# 4. 커밋이 필요한지 확인
if [ -n "$(git diff --cached --name-only)" ]; then
    echo ""
    echo "💾 변경사항 커밋 중..."
    git commit -m "fix: 파일 구조 변경 및 worktree 동기화"
    echo "✅ 커밋 완료"
else
    echo "✅ 커밋할 변경사항 없음"
fi

# 5. Git index 새로고침
echo ""
echo "🔄 Git index 새로고침 중..."
git read-tree HEAD
echo "✅ Git index 새로고침 완료"

# 6. 파일 경로 확인
echo ""
echo "📁 파일 경로 확인 중..."
if [ -f "workflow/WORKFLOW.md" ]; then
    echo "✅ workflow/WORKFLOW.md 존재 확인"
else
    echo "⚠️  workflow/WORKFLOW.md를 찾을 수 없습니다"
fi

# 7. Git 추적 파일 확인
echo ""
echo "🔍 Git 추적 파일 확인 중..."
if git ls-files | grep -q "workflow/WORKFLOW.md"; then
    echo "✅ workflow/WORKFLOW.md가 Git에서 추적 중입니다"
else
    echo "⚠️  workflow/WORKFLOW.md가 Git에서 추적되지 않습니다"
fi

# 8. 결과 요약
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Worktree 오류 해결 스크립트 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "다음 단계:"
echo "1. Cursor를 완전히 종료하세요 (⌘ + Q)"
echo "2. Cursor를 다시 시작하세요"
echo "3. 프로젝트를 다시 열어보세요"
echo ""
echo "문제가 계속되면 다음 명령을 실행하세요:"
echo "  git gc --prune=now"
echo "  git worktree repair"
echo ""








