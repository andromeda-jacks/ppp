# Cursor AI 자동화 권한 설정 가이드

이 문서는 Cursor AI의 자동화 기능과 권한 설정 방법을 안내합니다. 코드 변경 자동 승인, 파일 수정 자동 적용 등의 자동화를 통해 워크플로우를 더욱 효율적으로 만들 수 있습니다.

## 📋 목차

1. [자동화 개요](#자동화-개요)
2. [자동 승인 설정](#자동-승인-설정)
3. [권한 설정](#권한-설정)
4. [자동화 시나리오](#자동화-시나리오)
5. [보안 고려사항](#보안-고려사항)
6. [트러블슈팅](#트러블슈팅)

## 자동화 개요

### 자동화 가능한 작업

Cursor AI에서 자동화할 수 있는 작업들:

- ✅ **파일 생성/수정**: 코드 파일 자동 생성 및 수정
- ✅ **코드 변경 승인**: 제안된 코드 변경사항 자동 적용
- ✅ **터미널 명령 실행**: 빌드, 테스트, 설치 명령 자동 실행
- ✅ **Git 작업**: 커밋, 푸시 등 Git 작업 자동화
- ✅ **파일 검색 및 분석**: 코드베이스 분석 및 검색
- ✅ **설정 파일 관리**: 설정 파일 자동 생성 및 업데이트

### 자동화의 이점

- **시간 절약**: 반복적인 승인 작업 제거
- **일관성**: 일관된 코드 스타일 및 패턴 유지
- **효율성**: 워크플로우 자동 실행으로 생산성 향상
- **연속성**: 중단 없이 작업 진행 가능

## 자동 승인 설정

### 1. Cursor 설정에서 자동 승인 활성화

#### 방법 1: 설정 파일 수정

`.vscode/settings.json` 파일에 다음 설정 추가:

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": true,
  "cursor.chat.autoAcceptFileChanges": true,
  "cursor.chat.confirmBeforeRunningCommands": false,
  "cursor.chat.confirmBeforeApplyingChanges": false
}
```

#### 방법 2: Cursor UI에서 설정

1. **Cursor 설정 열기**

   - Mac: `⌘ + ,` (Command + 쉼표)
   - Windows/Linux: `Ctrl + ,`

2. **자동화 설정 활성화**
   - `Cursor > Settings > Features > Chat`
   - `Auto Accept Suggestions` 활성화
   - `Auto Apply Changes` 활성화
   - `Auto Run Commands` 활성화

### 2. 프롬프트 기반 자동 승인

프롬프트에 자동 승인 지시를 포함:

```
다음 작업들을 수행해주세요. 변경사항은 자동으로 적용해주세요:
1. 파일 생성 및 수정
2. 코드 변경 적용
3. 테스트 실행
4. 결과 확인

모든 변경사항을 자동으로 승인하고 적용해주세요.
```

### 3. .cursorrules에 자동화 규칙 정의

`.cursorrules` 파일에 자동화 규칙 추가:

```markdown
## 자동화 규칙

### 자동 승인 조건

- 파일 생성 및 수정: 자동 승인
- 코드 리팩토링: 자동 승인
- 테스트 작성: 자동 승인
- 문서 업데이트: 자동 승인
- 설정 파일 변경: 확인 후 승인

### 자동 실행 명령

- 빌드 명령: 자동 실행
- 테스트 명령: 자동 실행
- 린터 실행: 자동 실행
- 포맷팅: 자동 실행

### 확인이 필요한 작업

- 파일 삭제: 확인 필요
- Git 푸시: 확인 필요
- 환경 변수 변경: 확인 필요
- 의존성 설치: 확인 필요
```

## 권한 설정

### 1. 파일 시스템 권한

#### 읽기/쓰기 권한

```json
{
  "cursor.permissions.fileSystem": {
    "read": ["**/*"],
    "write": ["**/*"],
    "delete": ["**/*.tmp", "**/*.log"],
    "exclude": ["node_modules/**", ".git/**"]
  }
}
```

#### 안전한 파일만 자동 수정

```json
{
  "cursor.permissions.fileSystem": {
    "autoModify": [
      "**/*.ts",
      "**/*.tsx",
      "**/*.js",
      "**/*.jsx",
      "**/*.md",
      "**/*.json"
    ],
    "requireConfirm": ["**/.env*", "**/package.json", "**/tsconfig.json"]
  }
}
```

### 2. 터미널 명령 실행 권한

#### 안전한 명령 자동 실행

```json
{
  "cursor.permissions.terminal": {
    "autoRun": [
      "npm test",
      "npm run lint",
      "npm run format",
      "git status",
      "git diff"
    ],
    "requireConfirm": [
      "npm install",
      "npm uninstall",
      "git push",
      "git commit",
      "rm -rf",
      "sudo"
    ]
  }
}
```

#### 명령 실행 화이트리스트

```json
{
  "cursor.permissions.terminal": {
    "whitelist": ["npm", "yarn", "pnpm", "git", "node", "python", "go"],
    "blacklist": ["rm -rf /", "format c:", "sudo rm"]
  }
}
```

### 3. Git 작업 권한

#### Git 작업 자동화 설정

```json
{
  "cursor.permissions.git": {
    "autoCommit": true,
    "autoStage": true,
    "requireConfirmForPush": true,
    "requireConfirmForForcePush": true,
    "autoCommitMessage": "chore: auto-commit by Cursor AI"
  }
}
```

### 4. 네트워크 권한

#### API 호출 권한

```json
{
  "cursor.permissions.network": {
    "allowApiCalls": true,
    "allowedDomains": ["api.github.com", "registry.npmjs.org", "pypi.org"],
    "requireConfirm": ["*.local", "*.internal"]
  }
}
```

## 자동화 시나리오

### 시나리오 1: 완전 자동화 (개발 환경)

모든 작업을 자동으로 수행하는 설정:

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": true,
  "cursor.chat.confirmBeforeRunningCommands": false,
  "cursor.chat.confirmBeforeApplyingChanges": false,
  "cursor.permissions.fileSystem": {
    "autoModify": ["**/*"],
    "requireConfirm": []
  },
  "cursor.permissions.terminal": {
    "autoRun": ["npm test", "npm run lint"],
    "requireConfirm": ["git push", "npm install"]
  }
}
```

**사용 시기**:

- 로컬 개발 환경
- 빠른 프로토타이핑
- 테스트 및 실험

### 시나리오 2: 선택적 자동화 (프로덕션 환경)

중요한 작업만 확인하는 설정:

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": false,
  "cursor.chat.confirmBeforeRunningCommands": true,
  "cursor.chat.confirmBeforeApplyingChanges": false,
  "cursor.permissions.fileSystem": {
    "autoModify": ["**/*.ts", "**/*.tsx", "**/*.md"],
    "requireConfirm": ["**/package.json", "**/.env*", "**/tsconfig.json"]
  },
  "cursor.permissions.terminal": {
    "autoRun": ["npm test", "npm run lint"],
    "requireConfirm": ["npm install", "git push", "git commit"]
  }
}
```

**사용 시기**:

- 프로덕션 환경
- 중요 프로젝트
- 팀 협업 환경

### 시나리오 3: 보수적 자동화 (안전 우선)

대부분의 작업을 확인하는 설정:

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": false,
  "cursor.chat.autoApplyChanges": false,
  "cursor.chat.autoRunCommands": false,
  "cursor.chat.confirmBeforeRunningCommands": true,
  "cursor.chat.confirmBeforeApplyingChanges": true,
  "cursor.permissions.fileSystem": {
    "autoModify": [],
    "requireConfirm": ["**/*"]
  },
  "cursor.permissions.terminal": {
    "autoRun": [],
    "requireConfirm": ["**/*"]
  }
}
```

**사용 시기**:

- 중요 데이터 처리
- 보안이 중요한 프로젝트
- 초기 설정 단계

## 자동화 워크플로우 통합

### 워크플로우와 자동화 결합

워크플로우 문서의 각 단계에 자동화 설정을 통합:

#### 1단계: 프로젝트 생성 및 문서화 (자동화)

```markdown
## 자동화 설정

- 파일 생성: 자동 승인
- 문서 작성: 자동 승인
- 설정 파일 생성: 자동 승인
- 의존성 설치: 확인 후 승인
```

#### 3단계: 검토 및 수정 (자동화)

```markdown
## 자동화 설정

- 코드 수정: 자동 승인
- 리팩토링: 자동 승인
- 린터 오류 수정: 자동 승인
- 파일 삭제: 확인 필요
```

#### 4단계: 테스트 (자동화)

```markdown
## 자동화 설정

- 테스트 작성: 자동 승인
- 테스트 실행: 자동 실행
- 테스트 수정: 자동 승인
- 커밋: 확인 후 승인
```

## 보안 고려사항

### 1. 파일 접근 제한

#### 민감한 파일 보호

```json
{
  "cursor.permissions.fileSystem": {
    "protected": [
      "**/.env*",
      "**/.secrets*",
      "**/credentials.json",
      "**/config/production.json"
    ],
    "readOnly": ["**/node_modules/**", "**/.git/**"]
  }
}
```

### 2. 명령 실행 제한

#### 위험한 명령 차단

```json
{
  "cursor.permissions.terminal": {
    "blacklist": [
      "rm -rf /",
      "format c:",
      "sudo rm -rf",
      "del /f /s /q",
      "chmod -R 777 /"
    ],
    "requireSudo": false
  }
}
```

### 3. Git 작업 보호

#### 중요한 브랜치 보호

```json
{
  "cursor.permissions.git": {
    "protectedBranches": ["main", "master", "production"],
    "requireConfirmForPush": true,
    "requireConfirmForForcePush": true,
    "allowForcePush": false
  }
}
```

### 4. 감사 로그

#### 자동화 작업 로깅

```json
{
  "cursor.automation.audit": {
    "enabled": true,
    "logFile": ".cursor/audit.log",
    "logLevel": "info",
    "logEvents": [
      "fileModify",
      "commandRun",
      "gitOperation",
      "permissionRequest"
    ]
  }
}
```

## 프롬프트 템플릿

### 완전 자동화 프롬프트

```
다음 작업들을 수행해주세요. 모든 변경사항을 자동으로 적용해주세요:

1. [작업 설명]
2. [작업 설명]
3. [작업 설명]

자동화 설정:
- 파일 생성/수정: 자동 승인
- 코드 변경: 자동 적용
- 테스트 실행: 자동 실행
- 결과 확인: 자동 보고

모든 작업을 자동으로 진행하고, 완료 후 결과를 요약해주세요.
```

### 선택적 자동화 프롬프트

```
다음 작업들을 수행해주세요:

1. [작업 설명] - 자동 승인
2. [작업 설명] - 확인 필요
3. [작업 설명] - 자동 승인

자동화 규칙:
- 코드 파일 수정: 자동 승인
- 설정 파일 변경: 확인 필요
- 테스트 실행: 자동 실행
- Git 커밋: 확인 필요
```

### 보수적 프롬프트

```
다음 작업들을 수행해주세요. 각 변경사항을 확인 후 적용해주세요:

1. [작업 설명]
2. [작업 설명]
3. [작업 설명]

모든 변경사항을 제안만 하고, 적용 전에 확인 요청해주세요.
```

## 설정 파일 예시

### .vscode/settings.json (완전 자동화)

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": true,
  "cursor.chat.confirmBeforeRunningCommands": false,
  "cursor.chat.confirmBeforeApplyingChanges": false,
  "cursor.permissions.fileSystem": {
    "autoModify": [
      "**/*.ts",
      "**/*.tsx",
      "**/*.js",
      "**/*.jsx",
      "**/*.md",
      "**/*.json"
    ],
    "requireConfirm": ["**/.env*", "**/package.json"]
  },
  "cursor.permissions.terminal": {
    "autoRun": ["npm test", "npm run lint", "npm run format"],
    "requireConfirm": ["npm install", "git push"]
  },
  "cursor.permissions.git": {
    "autoCommit": false,
    "autoStage": true,
    "requireConfirmForPush": true
  }
}
```

### .vscode/settings.json (선택적 자동화)

```json
{
  "cursor.general.enableShadowWorkspace": true,
  "cursor.chat.autoAcceptSuggestions": true,
  "cursor.chat.autoApplyChanges": true,
  "cursor.chat.autoRunCommands": false,
  "cursor.chat.confirmBeforeRunningCommands": true,
  "cursor.chat.confirmBeforeApplyingChanges": false,
  "cursor.permissions.fileSystem": {
    "autoModify": ["**/*.ts", "**/*.tsx", "**/*.md"],
    "requireConfirm": ["**/package.json", "**/.env*", "**/tsconfig.json"]
  },
  "cursor.permissions.terminal": {
    "autoRun": ["npm test"],
    "requireConfirm": ["npm install", "git push", "git commit"]
  }
}
```

## 트러블슈팅

### 문제 1: 자동 승인이 작동하지 않음

**해결 방법**:

1. Cursor 설정에서 자동화 옵션 확인
2. `.vscode/settings.json` 파일 확인
3. Cursor 재시작
4. 권한 설정 확인

### 문제 2: 의도하지 않은 파일이 수정됨

**해결 방법**:

1. `cursor.permissions.fileSystem.autoModify` 설정 확인
2. 보호할 파일을 `requireConfirm`에 추가
3. `protected` 리스트에 민감한 파일 추가

### 문제 3: 위험한 명령이 실행됨

**해결 방법**:

1. `cursor.permissions.terminal.blacklist`에 위험한 명령 추가
2. `requireConfirm`에 중요한 명령 추가
3. 감사 로그 확인

### 문제 4: Git 작업이 자동으로 수행됨

**해결 방법**:

1. `cursor.permissions.git.autoCommit`을 `false`로 설정
2. `requireConfirmForPush`를 `true`로 설정
3. 보호된 브랜치 설정 확인

## 베스트 프랙티스

### 1. 점진적 자동화

- 처음에는 보수적 설정으로 시작
- 점차 자동화 범위 확대
- 각 단계에서 테스트 및 검증

### 2. 안전한 기본값

- 위험한 작업은 기본적으로 확인 필요
- 안전한 작업만 자동 승인
- 정기적인 설정 검토

### 3. 감사 및 모니터링

- 모든 자동화 작업 로깅
- 정기적인 로그 검토
- 이상 징후 모니터링

### 4. 팀 협업

- 팀원과 자동화 설정 공유
- 일관된 자동화 규칙 유지
- 문서화 및 교육

## 참고 자료

- [워크플로우 문서](./WORKFLOW.md) - 메인 워크플로우 가이드
- [모델 설정 가이드](./MODEL_SETUP.md) - 병렬 처리 모델 설정
- [Cursor 공식 문서](https://cursor.sh/docs) - Cursor 공식 문서
- [워크플로우 README](./README.md) - 워크플로우 프롬프트 알고리즘 개요

## 변경 이력

- 2025-11-11: 초기 자동화 권한 설정 문서 작성







