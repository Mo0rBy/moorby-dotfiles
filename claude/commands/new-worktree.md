---
description: Create a worktree and branch for one task, from the remote main branch
argument-hint: <repository path> <ticket ID or short summary>
---

Create a worktree for the task "$ARGUMENTS", as `workflow.worktrees` describes.

1. Run `git -C <repository path> worktree list`. If a worktree already holds the branch, use it and stop.
2. Name the branch as `git.branch-naming` gives.
3. Fetch, then create the worktree from the remote main branch, under `paths.worktree-root`. If `paths.worktree-root` has no value, ask for one.
   `git -C <repository path> fetch origin && git -C <repository path> worktree add -b <branch> <paths.worktree-root>/<repository>-<branch> origin/main`
4. Set it up as `workflow.worktree-setup` gives, and check that the commit hook exists.
5. Report the worktree path and the branch.
