#!/usr/bin/env bash
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)

skills=(
  simple-code
  behavioral-testing
  no-deltas
  no-comments
  unslop
  lint-discipline
  pr-review
)

skill_dirs=(
  "$HOME/.pi/agent/skills"
  "$HOME/.claude/skills"
  "$HOME/.agents/skills"
  "$HOME/.codex/skills"
  "$HOME/.cursor/skills"
  "$HOME/.gemini/config/skills"
  "$HOME/.gemini/antigravity/skills"
)

for skill_dir in "${skill_dirs[@]}"; do
  [[ -d "$skill_dir" ]] || continue

  for skill in "${skills[@]}"; do
    source_dir="$repo_dir/$skill"
    link="$skill_dir/$skill"

    if [[ -L "$link" && "$link" -ef "$source_dir" ]]; then
      continue
    fi
    if [[ -e "$link" || -L "$link" ]]; then
      printf 'Skipping existing path: %s\n' "$link" >&2
      continue
    fi

    ln -sn -- "$source_dir" "$link"
    printf 'Linked %s -> %s\n' "$link" "$source_dir"
  done
done
