#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: worktree.sh create <ticket-id> [base-branch]\n'
  printf '       worktree.sh list\n'
  printf '       worktree.sh sync <ticket-id> [base-branch]\n'
  printf '       worktree.sh clean <ticket-id>\n'
}

die() {
  printf '%s\n' "$*" >&2
  exit 1
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
  list) [[ $# == 1 ]] || { usage >&2; exit 2; } ;;
  clean) [[ $# == 2 ]] || { usage >&2; exit 2; } ;;
  create|sync) [[ $# == 2 || $# == 3 ]] || { usage >&2; exit 2; } ;;
  *) usage >&2; exit 2 ;;
esac

[[ $(git rev-parse --is-inside-work-tree) == true ]] || die 'Run inside a non-bare project checkout.'
if [[ $1 == list ]]; then
  exec git worktree list
fi

ticket=$2
export LC_ALL=C
[[ $ticket =~ ^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$ ]] || die 'Invalid ticket ID.'
branch=ai/$ticket

# Parse the first NUL-delimited field and consume the stream to preserve Git errors.
primary_field=$(git worktree list --porcelain -z | {
  IFS= read -r -d '' header || exit 1
  printf '%s' "$header"
  cat >/dev/null
})
[[ $primary_field == 'worktree '* ]] || die 'Could not locate the primary checkout.'
primary=${primary_field#worktree }
[[ $(git -C "$primary" rev-parse --is-inside-work-tree) == true ]] || die 'The primary checkout is unavailable.'
parent=$primary.worktrees
target=$parent/$ticket
[[ ! -L $parent && ! -L $target ]] || die "Worktree paths must be directories: $target"

if [[ $1 != clean ]]; then
  base=${3:-main}
  git check-ref-format "refs/heads/$base" >/dev/null || die 'Invalid base branch name.'
  base_sha=$(git rev-parse --verify "refs/heads/$base^{commit}") || die "Local base branch is missing: $base"
fi

if [[ $1 == create ]]; then
  [[ ! -e $target ]] || die "Worktree path already exists: $target"
  mkdir -p -- "$parent"
  git worktree add -b "$branch" -- "$target" "$base_sha"
  printf '%s\n' "$target"
  exit 0
fi

[[ -d $target ]] || die "Missing worktree: $target"
actual_root=$(git -C "$target" rev-parse --show-toplevel)
common=$(git rev-parse --path-format=absolute --git-common-dir)
target_common=$(git -C "$target" rev-parse --path-format=absolute --git-common-dir)
[[ $actual_root == "$target" && $common == "$target_common" ]] || die 'Target belongs to a different checkout.'
[[ $(git -C "$target" symbolic-ref -q HEAD) == "refs/heads/$branch" ]] || die 'Unexpected branch in worktree.'

if [[ $1 == sync ]]; then
  status=$(git -C "$target" status --porcelain=v1 --untracked-files=all --ignore-submodules=none)
  [[ -z $status ]] || die 'Sync requires a clean worktree.'
  if git -C "$target" merge-base --is-ancestor "$base_sha" HEAD; then
    printf 'Worktree already contains %s.\n' "$base"
    exit 0
  fi
  git -C "$target" merge --ff-only "$base_sha"
else
  status=$(git -C "$target" status --porcelain=v1 --untracked-files=all --ignored --ignore-submodules=none)
  [[ -z $status ]] || die 'Clean requires a worktree free of changes, untracked files and ignored files.'
  git -C "$primary" worktree remove -- "$target"
  printf 'Removed %s. Branch %s retained.\n' "$target" "$branch"
fi
