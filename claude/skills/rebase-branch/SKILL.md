---
name: rebase-branch
description: Bring a feature branch up to date with its base branch by rebasing, with a backup branch and a content check before the push. Use when the user asks to rebase, update or refresh a branch, when a pull request is behind its base, or after the lower branch of a stack merges.
---

# Rebase a branch onto its base

Follow `git.update-strategy` and `git.backup-branch`. If a higher layer overrides `git.update-strategy` with a merge, stop and follow the override instead.

## 1. Check the branch

In the worktree that holds the branch (`workflow.worktrees`):

```shell
git fetch origin
git status --porcelain
git rev-parse --abbrev-ref HEAD
```

Stop if the working tree has uncommitted changes, or if the branch is not the one the user named.

## 2. Make the backup

Create a backup branch at `HEAD`, named in the form that `git.backup-branch` gives for a rebase. Use `git branch <name> HEAD`.

## 3. Rebase

- For a branch cut from main: `git rebase origin/main`.
- For a branch whose lower branch merged: `git rebase --onto origin/main <old-base> <branch>`.

When a conflict needs a choice between the two sides, stop and show the user both sides. Keep both sides only where they do not overlap.

## 4. Check the content

The diff of the branch against its new base must match the diff of the backup against its old base:

```shell
diff <(git diff <old-base>...<backup>) <(git diff origin/main...HEAD)
```

Explain each difference, or restore from the backup and start again. Then run the tests of the repository (`test.command`).

## 5. Push

Push only when the user asked for it. Check the branch in the same chain (the Destructive git invariant):

```shell
test "$(git rev-parse --abbrev-ref HEAD)" = "<branch>" && git push --force-with-lease
```

After the push, compare `git rev-parse HEAD` with the remote branch and with the head commit of the pull request. If the code host dismisses approvals on push, tell the user.

## 6. Report

Give the backup branch name, the new head, the result of the content check and the tests, and the pull request URL on its own line.
