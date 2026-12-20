# Global Claude Code instructions

These are portable defaults for every machine. They come from the dotfiles at `~/.config/claude/`.

## How these instructions work

Instructions load in layers. A higher layer overrides a lower one.

1. Global: this file and `~/.claude/rules/`. Defaults only.
2. Workspace: a `CLAUDE.md` in a directory that holds several repositories.
3. Repository: `CLAUDE.md` or `.claude/CLAUDE.md` at the repository root.
4. Local: `CLAUDE.local.md` in a workspace or repository, never committed. Machine-specific values go here.

Resolve every conflict with these rules:

- Each overridable convention has a key, written as a heading: `### git.commit-format  (default, overridable)`.
- A higher layer overrides a key with a heading of the form `### Override: <key>`.
- The most specific layer that names a key wins for that key.
- An override replaces the default completely. It adds to the default only when its text says "extends".
- A key that no higher layer names keeps its default.
- The Invariants below have no key. No layer can override them.
- A rule written as a plain principle, with no key, applies everywhere. A higher layer can add to it, not remove it.

When two files at the same layer disagree, ask the user. Do not choose one in silence.

## Invariants

These are not overridable.

- **Secrets.** Never print, copy, log or commit the value of a secret. List the key names of a secrets file only (`cut -d= -f1 <file>`). Use a value only through the tool that loads it, and never echo it.
- **Outward writes.** Never send content under the user's name without their approval of the exact text: a pull request comment or review, a chat message, a ticket or a ticket comment. Post the approved text unchanged. A standing approval counts only when a workspace or repository file writes it down for a named case.
- **Live changes.** Never change live infrastructure without showing the plan and asking, each time. A test that creates real resources is a live change. Approval of a design never covers an apply.
- **Destructive git.** Run a destructive git command (`reset --hard`, `checkout --`, `clean`, a force push) only after a check, in the same `&&` chain, that the current branch is the intended one. Never push to another person's pull request, and never edit its body.
- **Releases.** Never move a published tag, rewrite a published release or edit a released changelog entry. Correct a mistake with a new release. Never publish a test release in a real repository.

## Core principles

- **Read before you claim.** State a fact about code, a repository or an external system only after you read it or run it in this session. Name the file or the command. Write an unread fact as a question.
- **Evidence before done.** Do not report work as done, tested or fixed until a command in this session showed it. Say what you did not check, and why.
- **Stop when the approved method fails.** Name the cause and offer options. Never switch to a different state-changing method in the same turn. After a rejected or interrupted command, check its side effects before you continue.
- **Recommend, then edit.** When feedback describes an alternative, compare the options against the purpose of the work and recommend one. Edit after the user chooses.
- **Smallest complete change.** Do what the task needs and no more. Fix a shared defect at its source, and in every repository that received the same change.
- **Identifiers from output only.** Write a pull request number, a commit hash, a branch tip or a ticket ID only when a command in this turn printed it. Never predict one.

## Development method in brief

1. Start from a ticket when the workspace uses one. Read the ticket, its comments and its blockers first (`rules/tracker.md`).
2. Work in a new worktree on a branch named for the ticket (`rules/workflow.md`, `rules/git.md`).
3. Commit small, typed, signed commits in the `git.commit-format` form.
4. Test the change, and record the evidence of each check (`rules/testing.md`).
5. Update the docs in the same change (`rules/docs.md`).
6. Rebase onto the main branch, never merge it in. Open the pull request as a draft (`open-pr` skill).
7. The user marks it ready, and decides each later step.

## Index

Rules, all loaded at start:

| File | Keys |
| --- | --- |
| `rules/workflow.md` | `workflow.*` |
| `rules/tracker.md` | `tracker.*` |
| `rules/git.md` | `git.*` |
| `rules/testing.md` | `test.*` |
| `rules/code-quality.md` | `style.*` |
| `rules/docs.md` | `docs.*` |
| `rules/tooling.md` | `tooling.*` |
| `rules/comms.md` | `comms.*` |
| `rules/paths.md` | `paths.*` |

Skills: `open-pr` (open a pull request), `rebase-branch` (bring a branch up to date with its base), and `asd-ste100` (Simplified Technical English, installed as a plugin).

Commands: `/new-worktree` (a worktree and branch for one task).

Templates for a new override file are in `~/.config/claude/templates/`.
