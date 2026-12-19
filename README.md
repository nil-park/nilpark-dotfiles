# nilpark-dotfiles

Windows에서 Git Bash와 코딩 에이전트를 사용하기 위한 개인 설정을 모아 둔 저장소입니다.

## 구성

- [`.bashrc`](.bashrc)는 Android 개발 도구 경로와 `fzf` 초기화, 셸 별칭을 설정합니다.
- [`.claude/`](.claude/), [`.codex/`](.codex/), [`.gemini/`](.gemini/)에는 각 도구에 적용하는 사용자 설정이나 지침이 있습니다.
- [`AGENTS.md`](AGENTS.md)와 [`CLAUDE.md`](CLAUDE.md)는 이 저장소를 수정할 때 적용하는 작업 지침입니다.

## 다른 PC에서 적용하기

1. 저장소를 별도 디렉터리에 복제하고, 필요한 설정을 검토한 뒤 홈 디렉터리의 기존 파일에 반영합니다.
2. `.bashrc`를 적용할 때는 JDK와 Android SDK 설치 경로를 확인합니다. 기본 경로와 다르면 `JAVA_HOME`과 `ANDROID_HOME`을 지정합니다.
3. 셸 별칭에 사용하는 `fzf`, `fd`, `bat`, `eza` 등은 필요한 도구만 설치합니다. `$HOME/.secrets/exports.sh`는 로컬 비밀 설정이 필요할 때 별도로 관리합니다.
4. 훅 바이너리, 에이전트 플러그인, 편집기 확장 등 나머지 외부 의존성은 [외부 의존성 문서](docs/dependencies.md)에서 확인합니다.

## 라이선스

이 저장소에는 별도의 라이선스가 지정되어 있지 않습니다.
