#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf '%s\n' 'Usage: bash install.sh [--user | --project] [--force]' \
    '  --user     Install in ~/.agents/skills (default)' \
    '  --project  Install in .agents/skills in the current directory' \
    '  --force    Replace an existing simple-paper SKILL.md if different'
}

scope=user
force=0
while (($#)); do
  case "$1" in
    --user) scope=user ;;
    --project) scope=project ;;
    --force) force=1 ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
source_file="$source_dir/skills/simple-paper/SKILL.md"
if [[ "$scope" == user ]]; then
  target="$HOME/.agents/skills/simple-paper"
else
  target="$PWD/.agents/skills/simple-paper"
fi
file="$target/SKILL.md"

if [[ ! -f "$source_file" ]]; then
  printf 'Missing source skill: %s\n' "$source_file" >&2; exit 1
fi
if [[ -L "$target" || -L "$file" ]]; then
  printf 'Refusing to modify a symlink: %s\n' "$target" >&2; exit 1
fi
if [[ -e "$file" ]]; then
  if cmp -s "$source_file" "$file"; then
    printf 'Already installed: %s\n' "$file"; exit 0
  fi
  if (( ! force )); then
    printf 'Existing skill differs: %s\nUse --force to update it.\n' "$file" >&2; exit 1
  fi
fi
mkdir -p -- "$target"
cp -- "$source_file" "$file"
printf 'Installed: %s\nStart a new Codex session and invoke $simple-paper.\n' "$file"
