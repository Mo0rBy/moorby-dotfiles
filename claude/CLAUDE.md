# Shared rules for every Claude Code session

These rules come from the dotfiles (`~/.config/claude/CLAUDE.md`) and apply on every machine.

## Worktrees

Make every change to a tracked file of a git repository in a separate worktree on its own branch, outside the repository's main checkout. Other sessions, agents and the user work in that checkout at the same time, so an edit there can collide with theirs or sweep their changes into your commit.

- Run `git worktree list` first, and reuse the worktree that already holds the branch.
- Never edit, reset, stash or check out in the main checkout, unless the user asks for that checkout by name (for example "pull main in ~/.config").
- Machine-only files that git ignores, such as `*.local` files, are the exception: no branch carries them, so write them where the tool reads them.
