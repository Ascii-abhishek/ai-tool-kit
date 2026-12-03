#!/usr/bin/env bash
set -e
export LC_ALL=C
unset CDPATH
shopt -s nullglob

usage() { echo 'Usage: install-symlinks.sh [--dry-run] [--uninstall]'; }
dry=0
remove=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --uninstall) remove=1 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done
[[ ${HOME:-} = /* && -d $HOME ]] || { echo 'Set HOME to an existing absolute directory.' >&2; exit 1; }
kit=$(cd -P -- "$(dirname "$0")/.." && pwd -P)
roots=("$HOME/.agents/skills" "$HOME/.claude/skills")
owned() { [[ -L $1 ]] && [[ $(readlink "$1") = "$2" ]]; }
valid_name() { [[ ${#1} -le 64 && $1 =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; }

if (( remove )); then
  for dir in "${roots[@]}"; do
    for link in "$dir"/*; do
      name=${link##*/}
      valid_name "$name" && owned "$link" "$kit/skills/$name" || continue
      printf 'unlink %s\n' "$link"
      if (( ! dry )); then rm -f "$link"; fi
    done
  done
  exit 0
fi

skills=()
for src in "$kit"/skills/*; do
  name=${src##*/}
  if [[ $name = _template-stack-skill && -L $src && $src -ef $kit/skills/template-stack-skill ]]; then
    continue
  fi
  [[ -d $src || -L $src ]] || continue
  if [[ -L $src || ! -f $src/SKILL.md ]] || ! valid_name "$name"; then
    printf 'Invalid skill directory: %s\n' "$src" >&2; exit 1
  fi
  skills+=("$src")
done
(( ${#skills[@]} )) || { printf 'No skills found in %s/skills\n' "$kit" >&2; exit 1; }

status=0
for dir in "${roots[@]}"; do
  for path in "${dir%/*}" "$dir"; do
    if [[ ( -e $path || -L $path ) && ! -d $path ]]; then
      printf 'Expected a directory: %s\n' "$path" >&2; exit 1
    fi
  done
  if (( ! dry )); then mkdir -p "$dir"; fi
  for src in "${skills[@]}"; do
    link=$dir/${src##*/}
    if [[ -e $link || -L $link ]]; then
      owned "$link" "$src" && continue
      printf 'Conflict, preserving %s\n' "$link" >&2; status=1; continue
    fi
    printf 'link %s -> %s\n' "$link" "$src"
    # The directory operand makes ln fail safely if another installer wins the race.
    if (( ! dry )); then ln -s "$src" "$dir/" || owned "$link" "$src" || status=1; fi
  done
done
exit "$status"
