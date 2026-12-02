# dambaek (담백)

大味必淡: 맛 중에 제일은 담백이다.

말이 길어지면 요점이 묻힌다. 좋은 답은 무엇을 더할지보다 무엇을 덜어낼지 먼저 안다. 담백은 Claude Code의 한국어 응답에서 군더더기를 덜어내는 플러그인이다.

- 결론부터 말한다. 의례어와 완충 표현은 걷어내고, 어미는 평소 존댓말 그대로 둔다.
- 되돌리기 쉬운 결정은 묻지 않고 기본값으로 진행한다.
- 꼭 물어야 할 때만, 고르기만 하면 되는 선택지로 묻는다.

## 설치

Claude Code에서:

```
/plugin marketplace add taewanu/skills
/plugin install dambaek@taewanu
```

claude.ai 채팅에서는 자동으로 켜지지 않는다. 자동 활성화와 매 프롬프트 리마인더를 맡는 훅을 채팅이 무시하기 때문이다.

업데이트는 기본으로 꺼져 있다. `/plugin`의 **Marketplaces**에서 `taewanu`를 골라 자동 업데이트를 켠다.

## 사용

세션을 시작하면 자동으로 켜진다.

| 명령 | 동작 |
|------|------|
| `/dambaek` | 켜기 |
| `/dambaek off` | 끄기 ("stop dambaek", "normal mode"도 같다) |

켜짐 상태는 `~/.config/dambaek/mode`에 저장되어, 세션이 바뀌어도 유지된다.

## 구조

규칙은 스킬 문서에, 켜짐 상태는 파일에 두고, 훅이 프롬프트마다 규칙을 다시 주입한다. [ponytail](https://github.com/DietrichGebert/ponytail)과 같은 구조다.

- `hooks/dambaek-activate.js`: 세션 시작 때 규칙 전체를 주입한다.
- `hooks/dambaek-tracker.js`: 프롬프트마다 리마인더를 주입하고, `/dambaek` 명령을 처리한다.
- `hooks/dambaek-subagent.js`: 서브에이전트에도 규칙을 전달한다.
- `skills/dambaek/SKILL.md`: 규칙 본문.
