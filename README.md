# Skills

Where there's a will, there's a third way.

When the options look limited, it's easy to settle. A third way rarely shows up on its own. It takes the effort to look again, and the belief that one exists. Believe in one, and you can create it.

These are the Claude Code skills I use for that effort: to step back, reframe, and see from different points of view. They ship as one plugin, `tw`, short for *third way*.

## Install

**Claude Code:**

```
/plugin marketplace add taewanu/skills
/plugin install tw@taewanu
```

**Codex and the ChatGPT desktop app:**

```
codex plugin marketplace add taewanu/skills
codex plugin add tw@taewanu
```

Restart the ChatGPT app, then type `$` to pick a skill, such as **TW: Step Back As User**.

**claude.ai** (also covers cloud sessions): add `taewanu/skills` at `claude.ai/customize/plugins`, then enable `tw`.

For drafts, install `tw-wip` the same way; they may change without notice.

Skills are called with the plugin prefix, such as `/tw-wip:nlq`.

**Updates are off by default.** In Claude Code, run `/plugin`, open **Marketplaces**, select `taewanu`, and turn on auto-update. On claude.ai, turn on **Sync automatically** for the marketplace, or select **Check for updates**. In Codex, run `codex plugin marketplace upgrade taewanu`.

**To edit the skills:** clone the repo and run `scripts/link-skills.sh`. It links only `personal/` into `~/.claude/skills` and `~/.agents/skills`, since Claude Code and Codex get the rest from the plugins.

## Get started

Run `/tw:step-back-as-user` on a flow you're stuck on. It walks the moment as your user and shows where they stall.

## Engineering

Skills for code and product work.

* **[step-back-as-user](plugins/tw/skills/step-back-as-user/SKILL.md)**: Step out of the solution frame and re-enter from the user's side. Two modes: **friction** (become the user, find where they stall) and **reference** (study how 2–3 peers solve the same moment and the tradeoffs they took). Stops before redesigning.

## Productivity

General workflow tools, not code-specific.

* **[visual-ui-compare](plugins/tw/skills/visual-ui-compare/SKILL.md)**: Turn a visual decision into a self-contained HTML page and open it in the browser: a side-by-side grid of variants with identical content, or a live preview with sliders when the choice is motion or a continuous range. Decide by eye, then patch the pick back into the code. Reach for it instead of an AskUserQuestion with 2+ visual options.

## Drafts

<details>
<summary>5 skills in <code>tw-wip</code>, still being tried out</summary>

* **[break-the-frame](plugins/tw-wip/skills/break-the-frame/SKILL.md)**: Force unexpected angles on a strategy, product or career situation by inverting your concrete assets.
* **[economics-first](plugins/tw-wip/skills/economics-first/SKILL.md)**: Trace a technical choice to what it moves (revenue, retention, cost, risk) and let that pick the option.
* **[edge-case-challenger](plugins/tw-wip/skills/edge-case-challenger/SKILL.md)**: Pressure-test one settled assumption with a fixed set of probes.
* **[nlq](plugins/tw-wip/skills/nlq/SKILL.md)**: Find the question a reader asks right after each sentence, and answer it in the text.
* **[rebuild-mental-model](plugins/tw-wip/skills/rebuild-mental-model/SKILL.md)**: Replace a half-known mental model: predict, see where it breaks, rebuild it as a step-through page.

</details>

## Plugins

Standalone plugins in the same marketplace, installed separately.

* **[dambaek](plugins/dambaek/README.md)** (담백, clean): Strips filler from Claude Code's Korean replies: conclusion first, no ritual politeness, easy-to-reverse decisions taken by default, and questions only when needed, as choices to pick from. Install with `/plugin install dambaek@taewanu`. In claude.ai chat it never turns on by itself, because chat ignores plugin hooks.
