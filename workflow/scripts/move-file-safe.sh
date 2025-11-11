#!/bin/bash

# 안전한 파일 이동 스크립트
# 사용법: ./move-file-safe.sh <원본경로> <대상경로>

set -e

if [ $# -ne 2 ]; then
    echo "❌ 사용법: $0 <원본경로> <대상경로>"
    echo "예시: $0 WORKFLOW.md workflow/WORKFLOW.md"
    exit 1
fi

SOURCE="$1"
DEST="$2"

echo "📦 안전한 파일 이동 시작..."
echo "원본: $SOURCE"
echo "대상: $DEST"
echo ""

# 1. 원본 파일 존재 확인
if [ ! -f "$SOURCE" ] && [ ! -d "$SOURCE" ]; then
    echo "❌ 오류: 원본 파일/디렉토리를 찾을 수 없습니다: $SOURCE"
    exit 1
fi

# 2. Git 저장소 확인
if [ ! -d ".git" ]; then
    echo "❌ 오류: Git 저장소가 아닙니다."
    exit 1
fi

# 3. 대상 디렉토리 생성 (필요시)
DEST_DIR=$(dirname "$DEST")
if [ ! -d "$DEST_DIR" ]; then
    echo "📁 대상 디렉토리 생성: $DEST_DIR"
    mkdir -p "$DEST_DIR"
fi

# 4. Git을 사용하여 파일 이동
echo "🔄 Git을 사용하여 파일 이동 중..."
if git mv "$SOURCE" "$DEST" 2>/dev/null; then
    echo "✅ Git mv 완료"
else
    # Git mv 실패 시 (새 파일인 경우)
    echo "⚠️  Git mv 실패, 일반 이동 후 추가..."
    mv "$SOURCE" "$DEST"
    git add "$DEST"
    if [ -f "$SOURCE" ] || [ -d "$SOURCE" ]; then
        git rm -r "$SOURCE" 2>/dev/null || true
    fi
    echo "✅ 파일 이동 완료"
fi

# 5. 변경사항 커밋
echo ""
echo "💾 변경사항 커밋 중..."
git commit -m "move: $(basename $SOURCE)을(를) $(dirname $DEST)로 이동"
echo "✅ 커밋 완료"

# 6. Git index 새로고침
echo ""
echo "🔄 Git index 새로고침 중..."
git read-tree HEAD
echo "✅ Git index 새로고침 완료"

# 7. 결과 확인
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 안전한 파일 이동 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "다음 단계:"
echo "1. Cursor를 완전히 종료하세요 (⌘ + Q)"
echo "2. Cursor를 다시 시작하세요"
echo "3. 프로젝트를 다시 열어보세요"
echo ""








