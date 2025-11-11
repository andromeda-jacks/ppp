#!/bin/bash

# Cursor 캐시 정리 스크립트
# Cursor의 내부 캐시를 정리하여 worktree 오류를 해결합니다.

set -e

echo "🧹 Cursor 캐시 정리 스크립트 시작..."
echo ""

# 1. Cursor 프로세스 확인
echo "📋 Cursor 프로세스 확인 중..."
if pgrep -f "Cursor" > /dev/null; then
    echo "⚠️  Cursor가 실행 중입니다. 먼저 Cursor를 종료하세요."
    echo "다음 명령으로 Cursor를 종료할 수 있습니다:"
    echo "  killall Cursor"
    echo ""
    read -p "지금 Cursor를 종료하시겠습니까? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        killall Cursor 2>/dev/null || echo "⚠️  Cursor 프로세스를 종료할 수 없습니다"
        sleep 2
    else
        echo "❌ Cursor를 종료하지 않았습니다. 수동으로 종료한 후 다시 실행하세요."
        exit 1
    fi
else
    echo "✅ Cursor가 실행되지 않습니다"
fi

# 2. Cursor 설정 디렉토리 확인
echo ""
echo "📁 Cursor 설정 디렉토리 확인 중..."
CURSOR_SETTINGS_DIR="$HOME/Library/Application Support/Cursor"
if [ -d "$CURSOR_SETTINGS_DIR" ]; then
    echo "✅ Cursor 설정 디렉토리 발견: $CURSOR_SETTINGS_DIR"
    
    # Worktree 관련 캐시 찾기
    echo ""
    echo "🔍 Worktree 관련 캐시 찾기 중..."
    find "$CURSOR_SETTINGS_DIR" -name "*worktree*" -o -name "*git*" -type f 2>/dev/null | head -10
    
    # Storage 디렉토리 확인
    STORAGE_DIR="$CURSOR_SETTINGS_DIR/User/workspaceStorage"
    if [ -d "$STORAGE_DIR" ]; then
        echo ""
        echo "📦 Workspace Storage 디렉토리 발견: $STORAGE_DIR"
        echo "⚠️  이 디렉토리는 Cursor의 워크스페이스 캐시를 포함합니다."
        echo "   삭제하면 워크스페이스 설정이 초기화될 수 있습니다."
        echo ""
        read -p "워크스페이스 Storage를 삭제하시겠습니까? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo "🗑️  Workspace Storage 삭제 중..."
            rm -rf "$STORAGE_DIR"
            echo "✅ Workspace Storage 삭제 완료"
        else
            echo "⏭️  Workspace Storage 삭제를 건너뜁니다"
        fi
    fi
    
    # CachedData 디렉토리 확인
    CACHED_DATA_DIR="$CURSOR_SETTINGS_DIR/CachedData"
    if [ -d "$CACHED_DATA_DIR" ]; then
        echo ""
        echo "📦 CachedData 디렉토리 발견: $CACHED_DATA_DIR"
        echo "⚠️  이 디렉토리는 Cursor의 캐시 데이터를 포함합니다."
        echo ""
        read -p "CachedData를 삭제하시겠습니까? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo "🗑️  CachedData 삭제 중..."
            rm -rf "$CACHED_DATA_DIR"
            echo "✅ CachedData 삭제 완료"
        else
            echo "⏭️  CachedData 삭제를 건너뜁니다"
        fi
    fi
else
    echo "⚠️  Cursor 설정 디렉토리를 찾을 수 없습니다: $CURSOR_SETTINGS_DIR"
fi

# 3. Git 상태 확인 및 동기화
echo ""
echo "📋 Git 상태 확인 중..."
if [ -d ".git" ]; then
    cd "$(git rev-parse --show-toplevel)"
    echo "✅ Git 저장소: $(pwd)"
    
    # Git index 재구성
    echo ""
    echo "🔄 Git index 재구성 중..."
    git read-tree HEAD
    git checkout-index -a -f
    
    # Git 상태 확인
    echo ""
    echo "📋 Git 상태:"
    git status --short
else
    echo "⚠️  Git 저장소를 찾을 수 없습니다"
fi

# 4. 결과 요약
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Cursor 캐시 정리 완료"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "다음 단계:"
echo "1. Cursor를 다시 시작하세요"
echo "2. 프로젝트를 다시 열어보세요"
echo "3. Worktree 오류가 해결되었는지 확인하세요"
echo ""
echo "문제가 계속되면:"
echo "1. Git worktree를 완전히 재생성"
echo "2. Cursor를 완전히 재설치"
echo ""







