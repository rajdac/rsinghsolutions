#!/bin/sh
set -eu
for skill in rs-feature rs-product rs-handoff rs-architect rs-milestone rs-brainstorm; do
  src=".agents/skills/$skill/SKILL.md"
  dest=".claude/skills/$skill/SKILL.md"
  test -f "$src"
  mkdir -p ".claude/skills/$skill"
  if test -e "$dest" || test -L "$dest"; then
    cmp "$src" "$dest" || { echo "Review differences in $dest" >&2; exit 1; }
  else
    cp -n "$src" "$dest"
    cmp "$src" "$dest"
  fi
done
