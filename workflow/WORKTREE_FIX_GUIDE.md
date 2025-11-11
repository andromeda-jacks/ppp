# Worktree 오류 근본 해결 가이드

이 문서는 Worktree 오류의 근본 원인을 해결하고 향후 발생을 방지하는 방법을 설명합니다.

## 🔍 문제 분석

### 오류 메시지

```
Failed to apply worktree to current branch: 
파일 '/Users/.../WORKFLOW.md'을(를) 확인할 수 없습니다.
```

### 근본 원인

1. **파일을 Git 없이 이동**: 파일 시스템에서 직접 이동하면 Git이 변경을 추적하지 못함
2. **커밋 누락**: 파일 이동 후 커밋하지 않아 Git index와 실제 파일 위치 불일치
3. **Cursor 캐시**: Cursor의 worktree 캐시가 이전 경로를 참조
4. **Git index 동기화 실패**: Git index가 최신 상태로 업데이트되지 않음

## ✅ 해결 방법

### 즉시 해결 (현재 오류 수정)

#### 방법 1: 자동 해결 스크립트 (권장)

```bash
# Worktree 오류 자동 해결
./workflow/scripts/fix-worktree.sh
```

#### 방법 2: 수동 해결

```bash
# 1. Git 상태 확인
git status

# 2. 변경사항 스테이징 및 커밋
git add -A
git commit -m "fix: 파일 구조 동기화"

# 3. Git index 새로고침
git read-tree HEAD

# 4. Cursor 완전 재시작
# Mac: ⌘ + Q 후 다시 시작
```

### 근본 해결 (향후 오류 방지)

#### 1. 파일 이동 시 Git 사용

**항상 Git을 사용하여 파일을 이동하세요:**

```bash
# ✅ 올바른 방법
git mv <원본경로> <대상경로>
git commit -m "move: <파일명>을(를) <대상경로>로 이동"
git read-tree HEAD

# ❌ 잘못된 방법 (하지 마세요!)
mv <원본경로> <대상경로>
```

#### 2. 안전한 파일 이동 스크립트 사용

```bash
# 안전한 파일 이동 스크립트
./workflow/scripts/move-file-safe.sh <원본경로> <대상경로>
```

이 스크립트는 다음을 자동으로 수행합니다:
- Git을 사용한 파일 이동
- 변경사항 커밋
- Git index 새로고침
- Cursor 재시작 안내

#### 3. .cursorrules 파일 활용

프로젝트 루트의 `.cursorrules` 파일에 파일 이동 규칙이 정의되어 있습니다.
Cursor AI가 파일을 이동할 때 자동으로 Git을 사용하도록 안내합니다.

#### 4. 변경사항 즉시 커밋

파일 이동 후 즉시 커밋하세요:

```bash
git add -A
git commit -m "refactor: 파일 구조 변경"
git read-tree HEAD
```

#### 5. Cursor 재시작

파일 구조 변경 후 Cursor를 재시작하세요:

1. 모든 변경사항 커밋
2. Cursor 완전 종료 (⌘ + Q)
3. Cursor 다시 시작
4. 프로젝트 다시 열기

## 🛡️ 예방 체크리스트

파일을 이동하기 전에 다음을 확인하세요:

- [ ] Git 저장소인가? (`git status` 확인)
- [ ] Git을 사용하여 이동할 수 있는가? (`git mv` 사용)
- [ ] 이동 후 즉시 커밋할 수 있는가?
- [ ] Git index를 새로고침할 수 있는가? (`git read-tree HEAD`)
- [ ] Cursor를 재시작할 수 있는가?

파일 이동 후 다음을 확인하세요:

- [ ] 파일이 올바른 위치에 있는가? (`ls <대상경로>`)
- [ ] Git에서 파일을 추적하고 있는가? (`git ls-files <대상경로>`)
- [ ] 변경사항이 커밋되었는가? (`git status`)
- [ ] Git index가 새로고침되었는가? (`git read-tree HEAD`)
- [ ] Cursor가 재시작되었는가?

## 📝 작업 흐름

### 올바른 파일 이동 작업 흐름

```
1. 파일 이동 계획 수립
   ↓
2. Git을 사용하여 파일 이동 (git mv)
   ↓
3. 변경사항 커밋 (git commit)
   ↓
4. Git index 새로고침 (git read-tree HEAD)
   ↓
5. Cursor 재시작
   ↓
6. 파일 위치 확인
   ↓
7. 완료
```

### 잘못된 파일 이동 작업 흐름 (하지 마세요!)

```
1. 파일 시스템에서 직접 이동 (mv)
   ↓
2. Git이 변경을 추적하지 못함
   ↓
3. Cursor가 이전 경로를 참조
   ↓
4. Worktree 오류 발생
   ↓
5. 문제 해결 필요
```

## 🔧 유틸리티 스크립트

### fix-worktree.sh

Worktree 오류를 자동으로 해결하는 스크립트입니다.

```bash
./workflow/scripts/fix-worktree.sh
```

**기능**:
- Git 상태 확인
- 변경사항 스테이징 및 커밋
- Git index 새로고침
- 파일 경로 확인
- Cursor 재시작 안내

### move-file-safe.sh

안전하게 파일을 이동하는 스크립트입니다.

```bash
./workflow/scripts/move-file-safe.sh <원본경로> <대상경로>
```

**기능**:
- Git을 사용한 파일 이동
- 변경사항 커밋
- Git index 새로고침
- Cursor 재시작 안내

## 🚨 문제 해결 단계

Worktree 오류가 발생하면 다음 단계를 따르세요:

1. **오류 확인**
   - 오류 메시지 확인
   - Git 상태 확인 (`git status`)
   - 파일 위치 확인 (`ls -la`)

2. **즉시 해결**
   - 자동 해결 스크립트 실행 (`./workflow/scripts/fix-worktree.sh`)
   - 또는 수동 해결 (Git 상태 동기화)

3. **근본 해결**
   - 파일 이동 방법 확인
   - .cursorrules 파일 확인
   - 예방 체크리스트 확인

4. **검증**
   - 파일 위치 확인
   - Git 추적 확인
   - Cursor 재시작
   - 오류 해결 확인

## 📚 관련 문서

- [문제 해결 가이드](./TROUBLESHOOTING.md) - 일반적인 문제 해결 방법
- [경로 참조 해결 가이드](./PATH_REFERENCE.md) - 경로 참조 문제 해결
- [작업 히스토리](./HISTORY.md) - 작업 일지 및 변경사항 기록
- [워크플로우 문서](./WORKFLOW.md) - 워크플로우 상세 가이드

## 💡 팁

1. **파일 이동 전 계획**: 파일을 이동하기 전에 계획을 수립하고 Git을 사용할 수 있는지 확인하세요.

2. **즉시 커밋**: 파일 이동 후 즉시 커밋하여 변경사항을 Git에 반영하세요.

3. **Git index 새로고침**: 파일 이동 후 `git read-tree HEAD`를 실행하여 Git index를 새로고침하세요.

4. **Cursor 재시작**: 파일 구조 변경 후 Cursor를 재시작하여 최신 상태를 인식하도록 하세요.

5. **자동화 스크립트 사용**: 가능한 한 자동화 스크립트를 사용하여 실수를 방지하세요.

## ✅ 검증

문제가 해결되었는지 확인하세요:

- [ ] Git 상태가 clean인가? (`git status`)
- [ ] 파일이 올바른 위치에 있는가? (`ls workflow/`)
- [ ] Git에서 파일을 추적하고 있는가? (`git ls-files workflow/`)
- [ ] Cursor가 재시작되었는가?
- [ ] Worktree 오류가 사라졌는가?

---

**마지막 업데이트**: 2025-11-11  
**다음 검토 예정일**: 문제 발생 시 즉시 업데이트








