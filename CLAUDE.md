Skills live under `skills/<bucket>/<skill-name>/`:

- `engineering/`: daily code and product work
- `productivity/`: daily non-code workflow tools
- `personal/`: tied to one person's own setup, never promoted
- `in-progress/`: drafts not yet ready to ship
- `deprecated/`: no longer used

`.claude-plugin/marketplace.json` defines two plugins, each listing its skills in its own `skills` array; there is no `plugin.json`, because a root manifest would merge both entries into one plugin.

- `tw` ships exactly the promoted set: every skill in `engineering/` and `productivity/`, each also referenced in the top-level `README.md`.
- `tw-wip` ships every skill in `in-progress/`, so drafts reach cloud sessions and claude.ai without being promoted. The README lists each one, linked to its `SKILL.md`, in the collapsed Drafts section.

Skills in `personal/` and `deprecated/` appear in neither plugin: personal skills depend on paths that exist only on one machine.

A `personal/` skill is one whose value depends on knowing a specific person's setup, so generalizing it away would stop it working. Keep the mechanics generic anyway and isolate the concrete values (paths, names, per-install configuration) in a single reference file the skill reads, so pointing it at a different setup means rewriting that one file.

Each skill entry in the top-level `README.md` must link the skill name to its `SKILL.md`.

The plugin entries deliberately carry no `version`, so Claude Code versions each plugin by commit SHA and any update fetches the latest push. Adding a version would mean an update finds nothing new until the field is bumped by hand. Updates themselves are off by default for third-party marketplaces, so the README tells users how to turn them on.

A skill's `description` is the only part loaded into context every turn, and it is truncated at 1,536 characters. Keep it under ~700: enough for the trigger phrases (Korean and English) that drive auto-invocation, with the mechanics and rationale in the body instead.

Run `scripts/link-skills.sh` to symlink every skill into `~/.claude/skills` and `~/.agents/skills`. Re-run it after adding, removing, or renaming a skill.

Skills that generate an HTML page should end with an export/action button (copy as JSON / prompt / markdown / values) that round-trips the user's interaction back into pasteable text, whenever the page involves interaction or a decision, so the user stays in the loop.
