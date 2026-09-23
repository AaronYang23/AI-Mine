#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
codex_dir=${CODEX_HOME:-"$HOME/.codex"}
skills_dir=${AGENTS_SKILLS_DIR:-"$HOME/.agents/skills"}
rules_source="$repo_root/rules/personal.md"
skill_source="$repo_root/.agents/skills/codex-config-maintenance"
rules_target="$codex_dir/AGENTS.md"
skill_target="$skills_dir/codex-config-maintenance"

if [ "${1:-}" != "--install" ] && [ "${1:-}" != "--check" ]; then
  printf 'Usage: %s --check|--install\n' "$0" >&2
  exit 2
fi

if [ ! -f "$rules_source" ] || [ ! -f "$skill_source/SKILL.md" ]; then
  printf 'Repository sources are missing.\n' >&2
  exit 1
fi

printf 'Rules: %s -> %s\nSkill: %s -> %s\n' "$rules_target" "$rules_source" "$skill_target" "$skill_source"

for target in "$rules_target" "$skill_target"; do
  if [ -L "$target" ]; then
    case "$target" in
      "$rules_target") expected=$rules_source ;;
      *) expected=$skill_source ;;
    esac
    if [ "$(readlink "$target")" != "$expected" ]; then
      printf 'Different symlink already exists: %s\n' "$target" >&2
      exit 1
    fi
  elif [ -e "$target" ] && { [ "$target" != "$rules_target" ] || [ ! -f "$target" ] || [ -s "$target" ]; }; then
    printf 'Existing content must be reviewed manually: %s\n' "$target" >&2
    exit 1
  fi
done

if [ "${1:-}" = "--check" ]; then
  printf 'Preflight complete; no changes made.\n'
  exit 0
fi

mkdir -p "$codex_dir" "$skills_dir"
if [ -f "$rules_target" ] && [ ! -L "$rules_target" ]; then
  backup="$rules_target.backup-$(date +%Y%m%d-%H%M%S)-$$"
  mv "$rules_target" "$backup"
  printf 'Backed up the existing empty file to %s\n' "$backup"
fi
if [ ! -L "$rules_target" ]; then
  ln -s "$rules_source" "$rules_target"
fi
if [ ! -L "$skill_target" ]; then
  ln -s "$skill_source" "$skill_target"
fi
printf 'Links installed. Start a new Codex session to verify discovery.\n'
