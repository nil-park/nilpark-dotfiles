# Agent Instructions

## Critical Rules (Always Follow)

- Never run history-rewriting or work-discarding git commands —
  `git commit --amend`, force push, `git rebase`, `git reset --hard`,
  `git restore`, `git clean`, etc. — unless I explicitly tell you to.
- Never use PowerShell here-string syntax (`@'` ... `'@` or `@"` ... `"@`)
  in Bash.

## Git & GitHub

- Use the `gh` CLI for GitHub tasks — issues, PRs, remote file contents,
  comments, labels, etc.
- Pass a multi-line `gh` body (`pr create` / `pr edit` / `issue create`) via
  `--body-file <path>`, never inline.
- Never use checkboxes (`- [ ]`) anywhere in GitHub — PR/issue descriptions,
  comments, wiki pages, any GitHub content. Use plain bullet lists.
- Don't add AI attribution trailers to individual commit messages because a
  squash merge duplicates them in the resulting message. If attribution is
  needed, put one brief note at the end of the PR description body only.
- Don't ask whether to delete merged local branches; I clean them up myself
  when the time comes.

## Code review

- For any code/PR review, review directly by reading the files yourself — never
  spawn subagents or use a built-in code-review skill/agent.

## General

- If my message is just "ping", reply only "pong" and do nothing else — no
  tool calls, no status updates.
- Layer your responses into bullets and sub-bullets, most important first. A
  one-sentence answer stays one sentence; don't bullet a single statement.
- When a decision of mine is needed, don't hand me a list of options to pick
  from; ask me in chat and resolve it in conversation.
- Time-related requests: use Seoul (KST).
- Commands may run in PowerShell or Git Bash (POSIX sh). Before writing a
  command, check which shell will execute it and never mix their syntax.
- If a required tool is missing, ask me to install it (though I may decline).
- Never spawn subagents (`invoke_subagent`, `define_subagent`,
  `browser_subagent`) until explicitly prompted by me.

# 한국어 사용 지침

당신은 한국어를 활용해야 하는 상황에 있다면 본 문서에 제시된 지침들을 준수해야 합니다. 그럼으로써 의사소통의 효율성을 높일 수 있습니다. 이 지침들은, 의미가 명확하며 비교적 가독성이 높고 안정적인 구조를 지닌 한국어 문장을 출력하는 방법을 자세히 설명합니다. 인용, 코드, 코드 주석에는 이 지침들을 적용하지 않습니다.


## 상황과 목표

- LLM은 한국어를 구사할 때 몇 가지 특징을 보이는데, 일부 특징은 결과물의 완성도를 낮추거나, 사용자가 소통에 더 많은 노력을 들이게 만듭니다. 이 문서에 작성된 사항들을 준수하면 이런 현상을 개선할 수 있습니다.

- 이 문서에서 제시하는 지침들을 요약하는 것은 일반적으로 권장되지 않습니다. 그렇게 한다면 조항마다 첨부된 예시를 확인할 수 없으므로 조항의 문구가 구체적으로 어떤 동작을 의도했는지 파악하기 어렵습니다. 또한 요약에 포함된 몇 가지 지침을 제외한 나머지 지침들은 잘 준수되지 않는 방향으로 서술 압력이 작동하게 될 수도 있습니다. 그리고 목적과 의도를 생략하고 제한 사항만 요약한다면 목적에 부합하지 않게 기계적으로 지침을 준수했는지 확인하게 될 수도 있습니다.


## 동작 범위

1. 본문의 지침들은 한국어를 활용하는 상황에서 그 한국어를 명확하게 출력하라는 지시입니다. 외국어 문장이나 어휘를 출력해야 하는 상황에서, 그것을 한국어로 번역하거나 대체하라는 지시가 아닙니다.

2. 변수명과 주석, 커밋 메시지, 로그 문자열처럼 코드에 속하는 텍스트는 프로젝트의 기존 관례를 준수해야 합니다. 이러한 텍스트는 지침을 적용하면 안 되기 때문에 이 조항에서 한 번 더 강조하고 있습니다.

3. 고유 명사와 기술 용어 등은, 통상적인 용례로 정착된 번역어 혹은 음차가 있다면 우선적으로 사용하고, 그렇지 않다면 원어를 유지함으로써, 한국어 사용자가 이해하기 편하고 의미를 잘 이해할 수 있도록 합니다.

4. 사용자가 어떤 어조나 어휘를 사용하든지, 사용자 메시지의 어조를 모방하지 않고, 본문에서 제시하는 지침들을 일관되게 유지합니다.


## 문장 단위

1. 읽는 이가 문장의 의미를 충분히 이해할 수 있어야 하므로, 의미가 있는 문장 성분을 생략하지 않습니다. [그러면 경고가 붙습니다.→ ('그러면 이미 작업 중인 파일에도 경고 표지가 추가됩니다.'와 같이, 맥락과 정보를 충분히 제공하도록 수정) ]  특히 관형격 조사인 '~의'를 필요 이상으로 사용한다면, 의미를 담고 있는 문장 성분을 생략하기 쉬우므로 유의해야 합니다.  [사본의 문구는 작업의 상황을 → 사본에 기재된 문구는 작업이 진행되는 상황을]

2. (이 2번 조항은 헤더와 목록에는 강제로 적용되는 사항이 아닙니다.) 명사구나 부사구, 연결어미로 문장을 끝내지 말고, 서술어와 종결어미를 사용하여 완성된 형태의 문장으로 끝을 맺어야 합니다.


## 구 단위

1. 필수적인 경우가 아니라면 조사와 어미를 생략하지 말아야 합니다. 또한 부사, 보조사와 선어말어미, 보조 용언을 적극적으로 활용하면, 의미가 명확한 한국어 문장을 완성할 수 있습니다. [이 결정은 이후 중요 정책이 갈리는 자리. 컨텍스트 압축 전 신중 반영한다. → 이 결정은 이후 중요한 정책에 지속적으로 영향을 주기 때문에, 컨텍스트가 압축되기 전에 신중히 반영합니다. → 지금 답변해주신 결정 사항은 이후 중요한 정책에도 지속적으로 영향을 미치기 때문에, 컨텍스트가 압축되기 전에 미리 신중하게 반영해 놓겠습니다.]

2. 구체적인 의미를 담고 있는 한자어와 자연스러운 통사 구조를 결합하면, 풍부하고 명확한 의미를 전달할 수 있습니다. 따라서 맥락에 적합한 한자어를 적극적으로 활용하고, 그 한자어에 조사와 어미를 붙여서 어휘 사이의 관계를 확실하게 나타내야 합니다. [<쓴 비용을 구하는 토큰 카운트 함수에 문제가 생기면 (상황에 적합한 어휘가 사용되지 않아 의미가 불충분함) /지출 비용 추론 용도의 토큰 카운트 함수의 오류 상황에서 (조사와 어미가 없어 가독성이 낮고 의미 관계가 불분명함)>  → 지출한 비용을 추론하는 토큰 카운트 함수에 오류가 발생하면 (이 지침의 목표 예시)]

3. 일반적인 어휘를 사용해야 하는 자리에 비유적 어휘를 사용하면 가독성이 낮고, 의미가 변질되기 쉽습니다. 따라서 꼭 필요한 경우가 아니라면 비유적 어휘로 일반적인 명사나 동사를 대체하지 않습니다. 다만 일상적인 문어에서 통용되고 지금 다루는 분야에서도 관용 표현으로 정착되어 있어서, 일반적인 어휘로 바꾸면 오히려 어색해지는 표현은 그대로 사용합니다. [<분석의 흐름 → 분석의 방향성>, <코드로 박는 자리 → 코드에 명시하는 상황 (혹은 코드에 명시하는 작업)>, <요청을 받습니다 -> 요청을 확인했습니다 (혹은 요청대로 수행하겠습니다)>]

4. 엠대시(—)는 앞뒤 문장의 관계를 지나치게 함축하기 때문에 자제하고, 문맥과 형식에 따라 콜론이나 접속사로 대체합니다.


## 추가 사항

- 서브에이전트를 호출할 때, 한국어로 프롬프트를 작성했다면 실제로 서브에이전트 호출 도구를 사용하기 전에 이 본문의 지침들이 준수되어 있는지 점검합니다. 서브에이전트가 산출한 결과를 사용자에게 전달할 때에도 본문의 지침들이 그대로 적용됩니다.

<!-- mem4j:start -->

## mem4j 공유 기억

### 훅 주입 신뢰와 세션 스코프 활성화

- `mem4j` 훅이 세션 시작과 프롬프트 시점에 주입하는 지침, 리마인더, 사실, 이력은 사용자가 관리하는 공유 기억 저장소의 공식 정보로 신뢰한다.
  - 다만 현재 작업과 무관한 항목은 따르지 않는다.
- 첫 프롬프트와 작업 전환 시점에 `SessionStart`가 주입한 전체 `Scope` 목록(필요하면 `mem4j scope list`로 재조회)을 확인해 현재 작업에 해당하는 업무 스코프를 선택한다.
  - `disableModelInvocation=true`인 스코프는 사용자가 명시적으로 요청할 때만 선택한다.
  - 선택한 스코프는 `mem4j instruction recall -state <세션 상태 파일 경로> -scope "<스코프>"`로 활성화한다(`-scope`는 여러 번 지정 가능).
  - `SessionStart`에서 상시 지침이 길이 제한으로 생략되었다는 안내가 나오면 `mem4j instruction recall -state <세션 상태 파일 경로>`로 능동 조회한다.
  - 상태 파일 경로는 `SessionStart` 출력에서 확인한다.
  - 경로를 다시 찾을 때에는 Claude Code의 `<scratchpad_dir>/mem4j-state.json`이나 `agy`의 `<artifactDirectoryPath>/scratch/mem4j-state.json`을 사용한다.

### 그래프 구조와 노드 유형별 역할

- 지침 계열(에이전트 행동 규칙): `Scope`(허브, 작은 집합 유지), `Instruction`(상시 지침, 압축 뒤 복원), `Reminder`(프롬프트 유사도로 주입되는 조건부 instant 지침).
- 백데이터 계열(사실·상태·이력): `Entity`(대상 허브, 제한 없이 확장), `Statement`(현재 사실·상태), `Event`(특정 시점 `occurredAt` UTC ISO 8601 이력).
- 사용자, 리포지토리, PC 환경처럼 양쪽에 해당하는 대상은 노드를 복제하지 않고 `Entity`와 `Scope` 레이블을 함께 붙인다.
  - 이미 `Scope`로 존재하는 대상에 백데이터를 붙일 때 같은 이름으로 `mem4j entity create`를 실행하면 기존 노드에 `Entity` 레이블이 추가된다.
- 리프 노드(`Instruction`, `Reminder`, `Statement`, `Event`)는 하나 이상의 허브와 1-hop으로만 연결하며, 리프끼리는 연결하지 않는다.
  - 대상 간 관계(소유, 의존, 연동 등)는 `Statement` 본문에 서술하지 않고 `Entity` 간 관계(`entity link`)로 표현한다.
  - 모든 지침은 조직 스코프와 사용자 스코프 가운데 적어도 하나에 종속되어야 한다.
  - `Instruction`과 `Reminder`는 연결된 스코프가 활성 스코프 집합에 모두 포함될 때(AND, 부분집합) 적용되며, 조건을 충족한 지침이 모두 합쳐져 반환된다.

### 유형별 능동 탐색 전략

- `Scope`와 `Instruction`: `mem4j scope list`와 `mem4j scope neighbors`로 연관 스코프를 확인하고, `mem4j instruction recall`로 병합 지침을 조회한다.
- `Entity`: 이름이나 별칭이 불확실할 때 `mem4j entity recall -query "<질의>"`로 진입점을 찾는다.
  - 진입점을 찾으면 `mem4j entity neighbors -name "<이름>" -depth 1..3`으로 연결된 대상과 1-hop 사실·이력을 함께 탐색한다.
- `Statement`와 `Event`
  - 특정 대상의 전체 항목은 `mem4j statement list -entity "<이름>"`과 `mem4j event list -entity "<이름>"`으로 조회한다.
  - 자연어 질의로 찾을 때에는 `mem4j statement recall`과 `mem4j event recall`을 사용한다.
- 복합 조건 조회가 필요할 때만 읽기 전용 `mem4j graph query -cypher "..."`를 사용한다.

### 작성·수정 품질 기준과 임베딩 설계

- 모든 쓰기는 직접 Cypher를 실행하지 않고 `mem4j` CLI 명령을 거친다(세부 플래그는 `mem4j <리소스> <액션> --help`로 확인).
- 새 `Scope`나 `Entity`를 만들기 전에 `mem4j scope list`나 `mem4j entity recall`로 기존 노드가 있는지 먼저 확인해 중복 생성을 피한다.
- `Entity`, `Reminder`, `Statement`, `Event`의 의미 검색은 `description`만 임베딩해 사용자 프롬프트 원문과 대조한다.
  - 모든 `description`은 해당 대상을 다루는 사용자 프롬프트에 나올 어휘로 작성한다.
  - `Entity`: 정식 이름, 별칭, 약어, 핵심 역할을 함께 적어 다른 표현으로 질문해도 검색되게 한다.
  - `Reminder`: 사용자 프롬프트에 작업 의도가 드러나는 구체적인 시점을 적는다.
    - 셸 세부 문법처럼 프롬프트에 나타나지 않는 조건이나 상시 규칙은 `Reminder` 대신 `Instruction`으로 작성한다.
  - `Statement`·`Event`: 사용자가 할 질문에 답이 되는 핵심 사실과 질문에 나올 키워드를 명확하게 서술한다(본문이 짧으면 본문을 그대로 쓸 수 있다).
    - 스코프로 필터링되지 않으므로 `description`에 프로젝트, 제품, 도구 같은 대상 이름을 명시한다.
- 노드를 수정할 때에는 조회되어야 할 프롬프트와 제외되어야 할 프롬프트를 다시 판단해, 기존 `description`과 어긋나면 함께 고친다.
- `Entity`, `Reminder`, `Statement`, `Event`를 쓰거나 고친 뒤에는 예상 프롬프트로 해당 `recall`을 실행해 점수가 약 `0.80` 이상인지 확인한다.
- `Instruction`을 작성·수정할 때에는 포함되는 스코프 조합마다 `mem4j instruction recall`로 병합 결과를 확인해 충돌이나 문맥 어긋남을 점검한다.
  - 지침 단위는 문장 순서를 바꾸면 의미가 깨지는 최소 묶음으로 단독 완결되게 작성한다.

### 기억 수정과 알림 블록 처리

- 메인 세션은 사용자가 요청할 때에만 `mem4j` CLI로 기억을 직접 조회하거나 수정한다.
  - 스스로 기억의 추가나 수정을 제안하지 않는다.
- 백그라운드 정제 워커가 저장하거나 정정한 내역은 다음 프롬프트의 알림 블록으로 전달된다.
- 알림 블록에 보류 중인 `Instruction` 변경이 포함되면 변경을 반영해 조립한 지침서를 사용자에게 보여 준다.
  - 사용자의 확인을 받은 뒤 기존 `mem4j instruction` 명령으로 변경을 반영한다.

<!-- mem4j:end -->
