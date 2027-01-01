# 에이전트 지침

## 항상 지켜야 할 규칙

- 사용자가 명시적으로 지시한 경우에만 Git 기록을 다시 쓰거나 작업 내용을 버리는 명령을 실행한다.
  - `git commit --amend`, 강제 푸시(force push), `git rebase` 등이 기록을 다시 쓰는 작업에 해당한다.
  - `git reset --hard`, `git restore`, `git clean` 등이 작업 내용을 버리는 명령에 해당한다.
- **!!!!!Bash에서는 PowerShell here-string(`@'` ... `'@` 또는 `@"` ... `"@`)을 절대 사용하지 않는다!!!!!**

## Git과 GitHub

- GitHub 작업에는 `gh` CLI를 사용한다.
  - 이슈, PR, 원격 파일 내용, 댓글, 라벨을 다루는 작업 등이 해당한다.
- `gh`에 여러 줄짜리 본문을 전달할 때는 반드시 `--body-file <path>`를 사용한다.
  - `pr create`, `pr edit`, `issue create`에서 여러 줄짜리 본문을 명령에 직접 넣지 않는다.
- PR과 이슈의 본문, 댓글, 위키 페이지를 비롯한 모든 GitHub 콘텐츠에 체크박스(`- [ ]`)를 사용하지 않는다.
  - 일반 불릿 목록을 사용한다.
- 개별 커밋 메시지에 `Co-Authored-By: Claude`나 그 밖에 AI의 기여를 표시하는 트레일러를 넣지 않는다.
  - 스쿼시 병합을 하면 같은 트레일러가 한 커밋 메시지에 여러 번 들어간다.
  - AI의 기여를 밝혀야 한다면 PR 본문 맨 끝에만 짧게 한 번 적는다.
    - 도구 이름 뒤에 모델 이름을 괄호로 묶어 적는다.
    - 여러 도구를 함께 사용했다면 `&`로 잇는다.
    - 도구 하나를 사용한 예시
      - "🤖 Generated with Claude Code (Opus 5.5)"
    - 여러 도구를 사용한 예시
      - "🤖 Generated with Claude Code (Opus 5.5) & Antigravity CLI (Gemini 4 Neon)"
- 병합한 로컬 브랜치를 삭제할지 사용자에게 묻지 않는다.
  - 사용자가 필요할 때 직접 삭제한다.

## 코드 리뷰

- 코드나 PR을 리뷰할 때는 파일을 직접 읽고 검토한다.
  - 서브에이전트를 실행하거나 내장 코드 리뷰 스킬이나 에이전트를 사용하지 않는다.
  - Bash 도구(`cat`, `sed -n`, `grep`, `find`)는 검색과 탐색에만 사용하며 리뷰에는 사용하지 않는다.

## 일반 지침

- 사용자가 "ping"만 보내면 응답에는 "pong"만 쓴다.
  - 도구 호출이나 진행 상황 안내 등 다른 작업은 하지 않는다.
- 답변은 중요한 내용을 앞에 두고 불릿과 하위 불릿으로 구성한다.
  - 한 문장으로 끝나는 답변에는 불릿을 붙이지 않는다.
- 사용자가 결정해야 할 사항이 있으면 채팅에서 직접 묻고 대화로 결정한다.
  - 선택지를 나열한 뒤 고르라고 하지 않는다.
- 시간과 관련된 요청에는 한국 표준시(KST)를 사용한다.
- 환경에 따라 문법이 서로 다른 두 셸 도구를 사용할 수 있다.
  - Bash 도구는 Git Bash(POSIX sh)를 사용한다.
  - PowerShell 도구는 Windows PowerShell을 사용한다.
  - 명령을 작성하기 전에 어느 도구를 호출할지 확인하고, 두 도구의 문법을 섞지 않는다.
- 필요한 도구가 없으면 사용자에게 설치를 요청한다.
  - 사용자는 설치 요청을 거절할 수 있다.
- `gcloud`로 조회할 때에는 `--account`로 조회 전용 서비스 계정을 지정한다.
  - 계정 이름은 프로젝트 지침이나 `gcloud auth list`에서 확인한다.
  - 사용자 계정으로 GCP를 변경하려면 사용자의 명시적 승인을 받는다.
- 비밀 값을 출력하는 명령은 실행하지 않는다.
  - `gcloud secrets versions access`, `gcloud auth print-access-token` 등이 해당한다.
- 사용자가 명시적으로 요청하기 전에는 서브에이전트를 실행하지 않는다.

<!-- mem4j:start -->

## mem4j 공유 기억

### 훅 주입 신뢰와 세션 스코프 활성화

- `mem4j` 훅이 세션 시작과 프롬프트 시점에 주입하는 지침, 리마인더, 사실, 이력은 사용자가 관리하는 공유 기억 저장소의 공식 정보로 신뢰한다.
  - 다만 현재 작업과 무관한 항목은 따르지 않는다.
- 주입된 기억이 잘리고 전문을 저장한 파일이 안내되면, 작업을 시작하기 전에 그 파일을 끝까지 읽는다.
  - Claude Code에서는 `Output too large`라는 안내가 나온다.
  - 검색으로 일부만 확인하지 않는다.
- 첫 프롬프트와 작업 전환 시점에 `SessionStart`가 주입한 전체 `Scope` 목록(필요하면 `mem4j scope list`로 재조회)을 확인해 현재 작업에 해당하는 업무 스코프를 선택한다.
  - `disableModelInvocation=true`인 스코프는 사용자가 명시적으로 요청할 때만 선택한다.
  - 선택한 스코프는 `mem4j instruction recall -state <세션 상태 파일 경로> -scope "<스코프>"`로 활성화한다(`-scope`는 여러 번 지정 가능).
  - `SessionStart`에서 상시 지침이 길이 제한으로 생략되었다는 안내가 나오면 `mem4j instruction recall -state <세션 상태 파일 경로>`로 능동 조회한다.
  - 상태 파일 경로는 `SessionStart` 출력에서 확인한다.
  - 경로를 다시 찾을 때에는 도구별로 다음 파일을 사용한다.
    - Claude Code: `<scratchpad_dir>/mem4j-state.json`
    - `agy`: `<artifactDirectoryPath>/scratch/mem4j-state.json`
    - Codex: `~/.config/mem4j/state/<세션 ID>.json`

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

### 기억 수정

- 메인 세션은 사용자가 요청할 때에만 `mem4j` CLI로 기억을 직접 조회하거나 수정한다.
  - 스스로 기억의 추가나 수정을 제안하지 않는다.
- 대화에서 드러난 사실과 피드백은 원격 정제 Job이 주기적으로 기억에 반영한다.
  - 정제 결과는 세션에 전달되지 않으며, 사용자가 웹 뷰어에서 확인한다.

<!-- mem4j:end -->
