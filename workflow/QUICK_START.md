# 빠른 시작 가이드

이 문서는 Cursor AI 워크플로우를 빠르게 시작하는 방법을 안내합니다.

## 🚀 5분 안에 시작하기

### 1단계: 설정 파일 준비 (1분)

#### .vscode/settings.json 설정

프로젝트 루트의 `.vscode/settings.json` 파일에 다음 설정 추가:

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": true,
  "cursor.chat.confirmBeforeRunningCommands": false,
  "cursor.chat.confirmBeforeApplyingChanges": false
}
```

#### .cursorrules 파일 설정

프로젝트 루트에 `.cursorrules` 파일을 생성하거나 `workflow/.cursorrules`를 복사:

```bash
# 방법 1: 심볼릭 링크 생성 (권장)
ln -s workflow/.cursorrules .cursorrules

# 방법 2: 파일 복사
cp workflow/.cursorrules .cursorrules
```

### 2단계: 자동화 설정 확인 (1분)

`.vscode/settings.json` 파일이 올바르게 설정되었는지 확인:

```bash
cat .vscode/settings.json
```

### 3단계: 워크플로우 실행 (3분)

#### 방법 1: 간단한 요청

Cursor 채팅에서 다음처럼 요청:

```
React와 TypeScript를 사용한 Todo 앱을 만들어줘.
워크플로우 문서를 따라 자동으로 진행해주세요.
```

#### 방법 2: 단계별 요청

```
1단계: 프로젝트 생성 및 문서화 작업을 시작해주세요.
- 프로젝트 구조 설계
- README.md 작성
- 설정 파일 생성
- 의존성 파일 작성

모든 작업을 병렬로 실행하고, 변경사항을 자동으로 적용해주세요.
```

## 📝 기본 사용법

### 자동 승인 사용

프롬프트에 자동 승인 지시를 포함:

```
다음 작업을 수행해주세요. 모든 변경사항을 자동으로 적용해주세요:
1. 파일 생성
2. 코드 작성
3. 테스트 작성
4. 문서 업데이트
```

### 병렬 실행 사용

여러 작업을 동시에 요청:

```
다음 작업들을 병렬로 수행해주세요:
1. 컴포넌트 A 작성 (채팅 1)
2. 컴포넌트 B 작성 (채팅 2)
3. 컴포넌트 C 작성 (채팅 3)
4. 테스트 작성 (채팅 4)
```

## ⚙️ 고급 설정

### 선택적 자동화

중요한 작업만 확인하는 설정:

```json
{
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": false,
  "cursor.chat.confirmBeforeRunningCommands": true,
  "cursor.chat.confirmBeforeApplyingChanges": false
}
```

### 보수적 자동화

대부분의 작업을 확인하는 설정:

```json
{
  "cursor.chat.autoAcceptSuggestions": false,
  "cursor.chat.autoApplyChanges": false,
  "cursor.chat.autoRunCommands": false,
  "cursor.chat.confirmBeforeRunningCommands": true,
  "cursor.chat.confirmBeforeApplyingChanges": true
}
```

## 🔍 문제 해결

### 자동 승인이 작동하지 않는 경우

1. `.vscode/settings.json` 파일 확인
2. Cursor 재시작
3. 설정이 올바른지 확인

### 파일이 자동으로 수정되지 않는 경우

1. 자동화 설정이 활성화되었는지 확인
2. 파일 권한 확인
3. Cursor 권한 설정 확인

## 📚 다음 단계

- [워크플로우 문서](./WORKFLOW.md) - 상세 워크플로우 가이드
- [모델 설정 가이드](./MODEL_SETUP.md) - 병렬 처리 모델 설정
- [자동화 권한 설정](./AUTOMATION.md) - 자동화 상세 가이드
- [워크플로우 README](./README.md) - 전체 개요

## 💡 팁

1. **처음에는 보수적 설정으로 시작**: 안전하게 시작한 후 점차 자동화 범위 확대
2. **프롬프트에 명시적으로 지시**: "자동으로 적용해주세요" 같은 명확한 지시 사용
3. **결과 확인**: 자동화된 작업의 결과를 정기적으로 확인
4. **설정 조정**: 프로젝트 특성에 맞게 설정 조정

## 🎯 체크리스트

시작 전 확인사항:

- [ ] `.vscode/settings.json` 파일 생성 및 설정 완료
- [ ] `.cursorrules` 파일 설정 완료
- [ ] 자동화 설정 확인 완료
- [ ] 워크플로우 문서 읽기 완료
- [ ] 테스트 요청으로 동작 확인 완료

이제 Cursor AI 워크플로우를 사용할 준비가 되었습니다! 🚀







