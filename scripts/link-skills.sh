#!/usr/bin/env bash
set -euo pipefail

# Symlinks this repo's skills into the local harness skill directories:
#   ~/.claude/skills : Claude Code, personal/ only, because the tw and tw-wip
#                      plugins already deliver every shipped skill
#   ~/.agents/skills : Codex and other Agent Skills-compatible harnesses, which
#                      cannot install Claude Code plugins, so every skill
# Symlinks rather than copies, so an edit here is live at once. Re-run after
# adding, removing, moving, or renaming a skill: links into this repo that no
# longer match a skill are removed. Skills under deprecated/ are never linked.

REPO="$(cd "$(dirname "$0")/.." && pwd)"

link_into() {
  local dest="$1" scope="$2"

  # A $dest that is itself a symlink into this repo would make us write the
  # per-skill links back into the repo's own skills/ tree. Bail instead.
  if [ -L "$dest" ]; then
    local resolved
    resolved="$(readlink -f "$dest" 2>/dev/null || python3 -c 'import os,sys;print(os.path.realpath(sys.argv[1]))' "$dest")"
    case "$resolved" in
      "$REPO"|"$REPO"/*)
        echo "error: $dest is a symlink into this repo ($resolved)." >&2
        echo "Remove it (rm \"$dest\") and re-run; the script recreates it as a real dir." >&2
        exit 1
        ;;
    esac
  fi

  mkdir -p "$dest"

  local wanted=()
  while IFS= read -r -d '' skill_md; do
    local src name target
    src="$(dirname "$skill_md")"
    name="$(basename "$src")"
    target="$dest/$name"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      rm -rf "$target"
    fi
    ln -sfn "$src" "$target"
    wanted+=("$name")
    echo "linked $name -> $src ($dest)"
  done < <(find "$scope" -name SKILL.md -not -path '*/deprecated/*' -print0)

  for link in "$dest"/*; do
    [ -L "$link" ] || continue
    case "$(readlink "$link")" in
      "$REPO"/skills/*) ;;
      *) continue ;;
    esac
    local name keep=""
    name="$(basename "$link")"
    for w in "${wanted[@]+"${wanted[@]}"}"; do
      [ "$w" = "$name" ] && keep=1 && break
    done
    if [ -z "$keep" ]; then
      rm "$link"
      echo "unlinked $name ($dest)"
    fi
  done
}

link_into "$HOME/.claude/skills" "$REPO/skills/personal"
link_into "$HOME/.agents/skills" "$REPO/skills"
