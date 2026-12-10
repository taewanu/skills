# dambaek (담백)

大味必淡: 맛 중에 제일은 담백이다.

Claude Code 응답에서 기름기를 걷어내는 플러그인.

- 의례어 없이 결론부터 말하는 한국어. 어미는 평소대로, 걷어내는 건 완충 표현뿐
- 되돌리기 쉬운 결정은 묻지 않고 기본값으로 진행
- 입력이 필요하면 열린 질문 대신 선택지 도구(Claude Code: AskUserQuestion, Codex Plan 모드: request_user_input)나 번호 선택지로 묻고, 유저는 클릭만 한다

## 설치

Claude Code 안에서:

```
/plugin marketplace add taewanu/skills
/plugin install dambaek@taewanu
```

## 사용

세션 시작 시 자동 활성화. 수동 제어:

| 명령 | 동작 |
|------|------|
| `/dambaek` | 활성화 (Codex: `$dambaek` 또는 "start dambaek") |
| `/dambaek off` | 비활성화 (Codex: `$dambaek off`; "stop dambaek", "normal mode"도 동일) |

Codex CLI는 모르는 슬래시 명령을 hook에 넘기지 않고 거부하므로, Codex에서는 `$` 형식이나 일반 문장으로 켜고 끈다.

상태는 `~/.config/dambaek/mode`에 저장되고 세션을 넘어 유지된다.

## 구조

ponytail(DietrichGebert/ponytail)과 같은 아키텍처: 규칙은 스킬 문서,
상태는 플래그 파일, 지속성은 매 프롬프트 hook 주입.

- `hooks/dambaek-activate.js`: SessionStart에 전체 규칙 주입
- `hooks/dambaek-tracker.js`: 매 프롬프트에 활성 리마인더 주입, `/dambaek` 명령 처리
- `hooks/dambaek-subagent.js`: 서브에이전트에 규칙 전파
- `skills/dambaek/SKILL.md`: 규칙 본문. 훅도 이 파일을 읽어 주입
- `hooks/dambaek-runtime.js`: 훅 공용 함수(상태 파일 읽기·쓰기, 규칙 주입)
