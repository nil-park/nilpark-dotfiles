# 에이전트 설정 참고 문서

`nilpark-dotfiles`는 Windows에서 Git Bash와 코딩 에이전트의 사용자 설정을 다른 PC에도 적용할 수 있도록 공개 가능한 파일을 관리합니다. 에이전트를 사용하는 여러 프로젝트에서 공통으로 적용할 지침은 도구별 사용자 설정에 두고, 이 저장소를 수정할 때 적용할 지침은 루트 `AGENTS.md`에 둡니다.

## 공식 문서 인덱스

`llms.txt`에서 주제를 찾은 뒤, 인덱스에 나오는 `.md` 링크를 열어 Markdown 원문을 읽습니다.

- [Antigravity 공식 문서 인덱스](https://antigravity.google/docs/llms.txt)
- [Claude Code 공식 문서 인덱스](https://code.claude.com/docs/llms.txt)
- [Codex 공식 문서 인덱스](https://developers.openai.com/codex/llms.txt) — 현재 ChatGPT 도움말의 Markdown 인덱스로 연결됩니다.

## 설정별 참고 문서

### Antigravity CLI (`agy`)

- `.gemini/GEMINI.md`의 사용자 지침을 손보거나 규칙 파일의 형식을 확인할 때 [규칙](https://antigravity.google/docs/rules.md)을 참고합니다.
- `mem4j` 연동에 쓰이는 이벤트나 훅 형식을 확인할 때 [훅](https://antigravity.google/docs/hooks.md)을 참고합니다. 설치된 `agy` 버전의 변경 내역은 `agy changelog`로 확인합니다.

### Claude Code

- `.claude/settings.json`은 세션 시작과 종료 등에서 `mem4j`를 호출하도록 설정합니다. 이벤트와 입출력 형식을 확인할 때 [훅 레퍼런스](https://code.claude.com/docs/en/hooks.md)를 참고합니다.
- `.bashrc`에 있는 Claude 실행 옵션을 확인할 때 [CLI 레퍼런스](https://code.claude.com/docs/en/cli-reference.md)를 참고합니다. `claude -p`의 비대화형 실행이나 JSON 출력은 [프로그래밍 방식으로 실행하기](https://code.claude.com/docs/en/headless.md)를 참고합니다.

### Codex

- `.codex/AGENTS.md`의 사용자 지침과 루트 `AGENTS.md`의 저장소 지침이 어떻게 함께 적용되는지 확인할 때 [AGENTS.md 지침 검색 순서](https://learn.chatgpt.com/docs/agent-configuration/agents-md.md)를 참고합니다.
- 명령과 플래그는 [CLI 레퍼런스](https://learn.chatgpt.com/docs/developer-commands.md?surface=cli)에서, 샌드박스와 승인 정책은 [승인 및 보안](https://learn.chatgpt.com/docs/agent-approvals-security.md)에서 확인합니다.

## Markdown 원문 저장 예시

필드명이나 코드 예제를 대조해야 할 때는 Git Bash에서 `curl`로 원문을 받아 확인할 수 있습니다. `.spec-docs/`에 날짜를 붙여 저장하면 어느 시점의 원문을 참고했는지 알 수 있습니다. 이 디렉터리는 Git 추적 범위에서 제외됩니다.

```bash
curl -fsSL --compressed --create-dirs https://antigravity.google/docs/rules.md -o ".spec-docs/agy-rules-$(date +%y%m%d).md"
curl -fsSL --compressed --create-dirs https://code.claude.com/docs/en/hooks.md -o ".spec-docs/claude-hooks-$(date +%y%m%d).md"
curl -fsSL --compressed --create-dirs https://learn.chatgpt.com/docs/agent-configuration/agents-md.md -o ".spec-docs/codex-agents-md-$(date +%y%m%d).md"
```
