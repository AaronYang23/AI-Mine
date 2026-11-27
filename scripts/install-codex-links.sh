#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd -P)
codex_dir=${CODEX_HOME:-"$HOME/.codex"}
skills_dir=${AGENTS_SKILLS_DIR:-"$HOME/.agents/skills"}
rules_source="$repo_root/rules/personal.md"
rules_target="$codex_dir/AGENTS.md"
paths_example="$repo_root/config/paths.example.json"
paths_target="$repo_root/local/paths.json"

if [ "${1:-}" != "--install" ] && [ "${1:-}" != "--check" ]; then
  printf 'Usage: %s --check|--install\n' "$0" >&2
  exit 2
fi

if [ ! -f "$rules_source" ] || [ ! -f "$paths_example" ] || [ ! -f "$repo_root/.agents/skills/codex-config-maintenance/SKILL.md" ]; then
  printf 'Repository sources are missing.\n' >&2
  exit 1
fi

check_link() {
  link_target=$1
  link_source=$2
  if [ -L "$link_target" ]; then
    if [ "$(readlink "$link_target")" != "$link_source" ]; then
      printf 'Different symlink already exists: %s\n' "$link_target" >&2
      exit 1
    fi
  elif [ -e "$link_target" ] && { [ "$link_target" != "$rules_target" ] || [ ! -f "$link_target" ] || [ -s "$link_target" ]; }; then
    printf 'Existing content must be reviewed manually: %s\n' "$link_target" >&2
    exit 1
  fi
}

printf 'Rules: %s -> %s\n' "$rules_target" "$rules_source"
check_link "$rules_target" "$rules_source"

# 全部入口先检查，避免同名冲突时只安装了部分 Skill。
for skill_file in "$repo_root"/.agents/skills/*/SKILL.md; do
  [ -f "$skill_file" ] || continue
  skill_source=${skill_file%/SKILL.md}
  skill_name=${skill_source##*/}
  skill_target="$skills_dir/$skill_name"
  printf 'Skill: %s -> %s\n' "$skill_target" "$skill_source"
  check_link "$skill_target" "$skill_source"
  legacy_target="$codex_dir/skills/$skill_name"
  if [ "$legacy_target" != "$skill_target" ] && { [ -e "$legacy_target" ] || [ -L "$legacy_target" ]; }; then
    printf 'Duplicate legacy Skill entry must be reviewed manually: %s\n' "$legacy_target" >&2
    exit 1
  fi
done

if { [ -e "$paths_target" ] || [ -L "$paths_target" ]; } && [ ! -f "$paths_target" ]; then
  printf 'Local path configuration is not a readable file: %s\n' "$paths_target" >&2
  exit 1
fi
printf 'Local paths: %s (existing content is preserved)\n' "$paths_target"

if [ "${1:-}" = "--check" ]; then
  printf 'Preflight complete; no changes made.\n'
  exit 0
fi

mkdir -p "$codex_dir" "$skills_dir" "$repo_root/local"
if [ -f "$rules_target" ] && [ ! -L "$rules_target" ]; then
  backup="$rules_target.backup-$(date +%Y%m%d-%H%M%S)-$$"
  mv "$rules_target" "$backup"
  printf 'Backed up the existing empty file to %s\n' "$backup"
fi
if [ ! -L "$rules_target" ]; then
  ln -s "$rules_source" "$rules_target"
fi
for skill_file in "$repo_root"/.agents/skills/*/SKILL.md; do
  [ -f "$skill_file" ] || continue
  skill_source=${skill_file%/SKILL.md}
  skill_name=${skill_source##*/}
  skill_target="$skills_dir/$skill_name"
  if [ ! -L "$skill_target" ]; then
    ln -s "$skill_source" "$skill_target"
  fi
done
if [ ! -e "$paths_target" ]; then
  cp "$paths_example" "$paths_target"
  printf 'Created local path configuration; fill in this computer\047s paths: %s\n' "$paths_target"
fi
printf 'Links installed. Start a new Codex session to verify discovery.\n'
