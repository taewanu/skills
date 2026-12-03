Each folder under `plugins/` is one plugin, with its own `.claude-plugin/plugin.json`; `.claude-plugin/marketplace.json` only points at those folders. A plugin's skills live in its `skills/<skill-name>/`, and Claude Code finds them there without a list.

- `plugins/tw/`: the promoted skills. Each is also referenced in the top-level `README.md`.
- `plugins/tw-wip/`: drafts not yet promoted, so they reach cloud sessions and claude.ai while still being tried out. The README lists each one in the collapsed Drafts section. New skills start here; promoting one is a `git mv` into `plugins/tw/skills/`.
- `plugins/dambaek/`: a standalone plugin with hooks.
- `personal/`: local only, linked on this machine and shipped in no plugin.

Keep every plugin in its own folder: claude.ai rejects a plugin whose folder contains another plugin's `plugin.json`.

A `personal/` skill either depends on one person's setup or is kept out of the plugins by choice. When it depends on a setup, keep the mechanics generic anyway and isolate the concrete values (paths, names, per-install configuration) in a single reference file the skill reads, so pointing it at a different setup means rewriting that one file.

Each skill entry in the top-level `README.md` must link the skill name to its `SKILL.md`.

The `plugin.json` files deliberately carry no `version`, so Claude Code versions each plugin by commit SHA and any update fetches the latest push. Adding a version would mean an update finds nothing new until the field is bumped by hand. Updates themselves are off by default for third-party marketplaces, so the README tells users how to turn them on. `claude plugin validate .` warns about the missing version; that warning is the intended state.

A skill's `description` is the only part loaded into context every turn, and it is truncated at 1,536 characters. Keep it under ~700: enough for the trigger phrases (Korean and English) that drive auto-invocation, with the mechanics and rationale in the body instead.

Run `scripts/link-skills.sh` after adding, removing, moving, or renaming a skill. It links only `personal/` into `~/.claude/skills`, because Claude Code loads every shipped skill from the `tw` and `tw-wip` plugins and a second copy would duplicate it; `~/.agents/skills` gets every skill, since other harnesses cannot install the plugins. Links into this repo that no longer match a skill are removed.

Skills that generate an HTML page should end with an export/action button (copy as JSON / prompt / markdown / values) that round-trips the user's interaction back into pasteable text, whenever the page involves interaction or a decision, so the user stays in the loop.
