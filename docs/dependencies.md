# 외부 의존성

이 문서는 `nilpark-dotfiles` 설정 파일이 참조하는 외부 도구, 플러그인, 편집기 확장을 정리한다. [README.md](../README.md)에 적힌 `fzf`, `fd`, `bat`, `eza`, JDK, Android SDK 외에 추가로 필요한 항목을 모았다.

## 로컬 실행 바이너리

Windows 기준 실행 파일은 모두 `$HOME/.local/bin`에 배치한다. Codex 훅과 메시징 스킬은 실행 파일을 확장자 없이 `PATH`에서 호출하므로 `$HOME/.local/bin`이 `PATH`에 들어 있어야 한다.

| 실행 파일 | 출처 | 설치 또는 빌드 방법 | 사용 위치 |
| --- | --- | --- | --- |
| `mem4j.exe` | [nil-park/mem4j](https://github.com/nil-park/mem4j) | `make install` | `.claude/settings.json`, `.codex/hooks.json`, `.gemini/config/hooks.json` |
| `statusline.exe` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `make statusline` 후 `$HOME/.local/bin`에 복사 | `.claude/settings.json`, `.gemini/antigravity-cli/tracked.settings.json` |
| `agy-hook.exe` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `make agy-hook` | `.gemini/config/hooks.json` |
| `codex-hook.exe` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `make codex-hook` | `.codex/hooks.json` |
| `claude-queue.exe` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `make claude-queue` | `.claude/skills/copilot-message/SKILL.md`, `.gemini/antigravity-cli/skills/claude-message/SKILL.md` |
| `copilot-queue.exe` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `make copilot-queue` | `.claude/skills/copilot-message/SKILL.md` |

## 에이전트 마켓플레이스와 플러그인

| 항목 | 출처 | 사용 위치 |
| --- | --- | --- |
| `project-skills-bootstrap` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `.claude/settings.json`, `.codex/tracked.config.toml` |
| `user-tools-bootstrap` | [nil-park/claude-workflow-kit](https://github.com/nil-park/claude-workflow-kit) | `.claude/settings.json` |
| `fluent-korean` | [snflkd/fluent-korean](https://github.com/snflkd/fluent-korean) | `.claude/settings.json` (플러그인과 `outputStyle`) |
| `gopls-lsp` | `claude-plugins-official` | `.claude/settings.json` |

## 편집기와 글꼴

| 항목 | 출처 또는 설치 | 사용 위치 | 역할 |
| --- | --- | --- | --- |
| Git File Explorer | [nil-park/git-file-explorer](https://github.com/nil-park/git-file-explorer) | `.vscode/settings.json` | `.gitignore`로 제외 항목이 많은 홈 디렉터리에서 추적 파일 탐색 |
| Prettier (`esbenp.prettier-vscode`) | VS Code Marketplace | `AppData/Roaming/Antigravity IDE/User/settings.json` | JSON, JSONC, Markdown, YAML 기본 포매터 |
| Ruff (`charliermarsh.ruff`) | VS Code Marketplace | `AppData/Roaming/Antigravity IDE/User/settings.json` | Python 기본 포매터와 import 정렬 |
| `Roboto Mono` | 별도 설치 | `AppData/Roaming/Antigravity IDE/User/settings.json` | 편집기와 터미널 글꼴 |
| Antigravity IDE | 별도 설치 | `.bashrc` (`code` 별칭) | `code` 별칭의 실행 대상 |

- `.vscode/settings.json`의 `gitFileExplorer.include`에는 정확한 경로나 `.refs/**`처럼 앞부분이 고정된 glob만 등록한다.
  - `**/settings.json`이나 `*.md`처럼 앞부분이 고정되지 않은 glob을 추가하면 확장이 홈 디렉터리 전체를 탐색한다.
  - 전체 탐색 중에는 트리 표시가 느려지고 CPU 사용량이 높아진다.

## `.bashrc`의 추가 도구와 조건부 경로

- 별칭에서 직접 호출하는 도구: `git`, `vim`, `claude`
- 디렉터리가 있을 때만 `PATH`에 추가하는 선택 도구: Codex, `scrcpy`, `gradle`, `DockerSandboxes`, `GnuWin32`, `ffmpeg`
- 별칭 정의와 각 도구의 버전, 로컬 경로는 [`.bashrc`](../.bashrc)에서 확인한다.
