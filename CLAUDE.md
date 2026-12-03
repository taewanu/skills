Skills live under `skills/<bucket>/<skill-name>/`:

- `engineering/`: daily code and product work
- `productivity/`: daily non-code workflow tools
- `personal/`: local only, linked on this machine and never shipped in a plugin
- `in-progress/`: drafts not yet ready to ship
- `deprecated/`: no longer used

`.claude-plugin/marketplace.json` defines three plugins. `tw` and `tw-wip` share `skills/` as their plugin root and list their skills in their own `skills` arrays. There is no `plugin.json` for them, because a shared manifest would merge both entries into one plugin, and their root stays `skills/` rather than the repo root, because claude.ai rejects a plugin whose folder contains another plugin's `plugin.json`. `dambaek` is a standalone plugin with hooks, in `plugins/dambaek/` with its own `plugin.json`. Each entry sets `"strict": false`: claude.ai rejects an entry without a `plugin.json` unless it does, though the CLI accepts it.

- `tw` ships exactly the promoted set: every skill in `engineering/` and `productivity/`, each also referenced in the top-level `README.md`.
- `tw-wip` ships every skill in `in-progress/`, so drafts reach cloud sessions and claude.ai without being promoted. The README lists each one, linked to its `SKILL.md`, in the collapsed Drafts section.

Skills in `personal/` and `deprecated/` appear in neither plugin.

A `personal/` skill either depends on one person's setup or is kept out of the plugins by choice. When it depends on a setup, keep the mechanics generic anyway and isolate the concrete values (paths, names, per-install configuration) in a single reference file the skill reads, so pointing it at a different setup means rewriting that one file.

Each skill entry in the top-level `README.md` must link the skill name to its `SKILL.md`.

The plugin entries deliberately carry no `version`, so Claude Code versions each plugin by commit SHA and any update fetches the latest push. Adding a version would mean an update finds nothing new until the field is bumped by hand. Updates themselves are off by default for third-party marketplaces, so the README tells users how to turn them on.

A skill's `description` is the only part loaded into context every turn, and it is truncated at 1,536 characters. Keep it under ~700: enough for the trigger phrases (Korean and English) that drive auto-invocation, with the mechanics and rationale in the body instead.

Run `scripts/link-skills.sh` after adding, removing, moving, or renaming a skill. It links only `personal/` into `~/.claude/skills`, because Claude Code loads every shipped skill from the `tw` and `tw-wip` plugins and a second copy would duplicate it; `~/.agents/skills` gets every skill, since other harnesses cannot install the plugins. Links into this repo that no longer match a skill are removed.

Skills that generate an HTML page should end with an export/action button (copy as JSON / prompt / markdown / values) that round-trips the user's interaction back into pasteable text, whenever the page involves interaction or a decision, so the user stays in the loop.
