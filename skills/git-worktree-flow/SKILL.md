---
name: git-worktree-flow
description: Create, inspect, fast-forward and remove isolated Git worktrees for parallel tickets. Use when working on multiple changes in one repository or when asked to create, sync, list or clean a ticket worktree.
---

# Git worktree flow

## Commands

- Run [worktree.sh](scripts/worktree.sh) inside the target repository. Use Git 2.35 or newer and Bash.
- `worktree.sh create DEMO-7 main` creates branch `ai/DEMO-7` from the explicit local base and checks it out under the primary checkout’s sibling directory `<repo>.worktrees/`.
- `worktree.sh list` lists Git’s registered worktrees.
- `worktree.sh sync DEMO-7 main` fast-forwards a clean topic branch when possible. Fetch and update the local base explicitly before using it. Resolve a diverged branch using the project’s approved merge or rebase procedure.
- `worktree.sh clean DEMO-7` removes the checkout when it is clean and retains the branch. Move private handoffs and ignored outputs you want to keep before cleanup.

## Rules

- Open each worktree as the runner’s working directory and read its own project instructions.
- Share the pinned base and candidate SHAs in handoffs. Each parallel role uses its own checkout or a read-only candidate snapshot.
- Close sessions using the worktree before syncing or removing it. Worktree setup can trigger Git hooks, so use a trusted project.
