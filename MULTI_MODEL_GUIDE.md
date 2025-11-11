# 멀티 모델 모드 사용 가이드

이 프로젝트는 멀티 모델 병렬 처리 워크플로우가 설정되어 있습니다. 여러 AI 모델을 동시에 사용하여 작업 시간을 3-4배 단축할 수 있습니다.

## 🚀 빠른 시작

### 1. 멀티 모델 모드 활성화 확인

프로젝트 루트의 `.vscode/settings.json`에 다음 설정이 포함되어 있습니다:

```json
{
  "cursor.chat.enableMultiModelMode": true,
  "cursor.chat.parallelProcessing": true,
  "cursor.chat.autoApplyChanges": true
}
```

### 2. 여러 채팅 세션 열기

1. **Cursor에서 여러 채팅 창 열기**
   - `Cmd/Ctrl + L`로 새 채팅 열기
   - 각 채팅에 다른 모델 선택

2. **모델 할당 예시**:
   ```
   채팅 1: claude-4-opus (프로젝트 구조 설계)
   채팅 2: gemini-2.5-pro (README 작성)
   채팅 3: claude-4-sonnet (설정 파일 생성)
   채팅 4: gpt-4-turbo (의존성 파일 작성)
   ```

3. **동시 실행**
   - 모든 채팅에서 동시에 작업 시작
   - 각 작업이 병렬로 진행됨

## 📋 워크플로우 단계별 모델 배치

### 1단계: 프로젝트 생성 및 문서화
- **claude-4-opus**: 프로젝트 구조 분석 및 설계
- **gemini-2.5-pro**: README.md 작성
- **claude-4-sonnet**: 설정 파일 생성
- **gpt-4-turbo**: 의존성 파일 작성

### 2단계: 하위 워크플로우 생성
- **o3**: 요구사항 분석 및 기능 추출
- **claude-4-opus**: 작업 분해 및 의존성 파악
- **claude-4-sonnet**: 워크플로우 문서화

### 3단계: 검토 및 수정
- **claude-4-sonnet**: 컴포넌트 1-3 검토
- **gpt-4.1**: 컴포넌트 4-6 검토
- **claude-4-sonnet**: 컴포넌트 7-10 검토
- **gpt-4-turbo**: 문서 검토

### 4단계: 테스트
- **claude-4-sonnet**: 단위 테스트 그룹 1
- **gpt-4-turbo**: 단위 테스트 그룹 2
- **claude-4-sonnet**: 통합 테스트

### 5단계: 개선 및 재검토
- **claude-4-opus**: 성능 분석 및 최적화
- **claude-4-sonnet**: 코드 품질 개선 그룹 1
- **gpt-4-turbo**: 코드 품질 개선 그룹 2
- **gemini-2.5-pro**: 문서 개선

## 💡 사용 팁

### 병렬 작업 요청 방법

단일 채팅에서도 병렬 작업을 요청할 수 있습니다:

```
다음 작업들을 동시에 수행해주세요:

1. [작업 A] - 프로젝트 구조 설계
2. [작업 B] - README.md 작성  
3. [작업 C] - 설정 파일 생성
4. [작업 D] - 의존성 파일 작성

각 작업은 독립적으로 진행 가능하며, 모든 작업을 동시에 시작해주세요.
```

### 자동화 기능

다음 작업들은 자동으로 승인 및 적용됩니다:
- ✅ 파일 생성 및 수정
- ✅ 코드 리팩토링
- ✅ 테스트 작성
- ✅ 문서 업데이트

### 시간 단축 효과

- **순차 실행**: 약 130분
- **병렬 실행**: 약 35분
- **시간 단축**: 약 **3.7배 빠름** ⚡

## 📚 관련 문서

- [워크플로우 문서](./workflow/WORKFLOW.md) - 전체 워크플로우 가이드
- [모델 설정 가이드](./workflow/MODEL_SETUP.md) - 모델 선택 및 설정 방법
- [자동화 가이드](./workflow/AUTOMATION.md) - 자동화 설정 상세 가이드
- [빠른 시작](./workflow/QUICK_START.md) - 5분 안에 시작하기

## 🔧 문제 해결

멀티 모델 모드가 작동하지 않을 경우:

1. Cursor 재시작
2. `.vscode/settings.json` 설정 확인
3. `.cursorrules` 파일 확인
4. [문제 해결 가이드](./workflow/TROUBLESHOOTING.md) 참고

---

**마지막 업데이트**: 2025-11-11

