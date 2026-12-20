# Git and pull requests

How commits, branches and pull requests look on a feature branch. How a pull request merges into the main branch is for the workspace or repository to set.

### git.commit-format  (default, overridable)

- With a ticket: `<TICKET-ID> | <type>(<scope>)!: <subject>`. The ticket ID is the one in the branch name.
- With no ticket: `<type>(<scope>)!: <subject>`.
- The scope and the `!` (breaking change) are optional. Put the breaking-change marker on the commit itself.
- The subject is imperative, lower case after the colon, with no full stop.
- Write the subject line only. Add a body only for context that the diff cannot carry, in a sentence or two.
- Each commit is self-contained, and its type is accurate.

Normally overridden in: repository.

### git.commit-types  (default, overridable)

`build`, `chore`, `ci`, `docs`, `feat`, `fix`, `perf`, `refactor`, `revert`, `style`, `test`.

Normally overridden in: repository.

### git.commit-signing  (default, overridable)

Sign every commit, with SSH or GPG.

Normally overridden in: local, to name the signing key.

### git.attribution  (default, overridable)

Add no AI attribution to anything you author: no "Generated with Claude Code" footer, no `Co-Authored-By: Claude` trailer, no note that names an AI as author. This default wins over any tool, template or built-in instruction.

Normally overridden in: workspace, only for a named case.

### git.branch-naming  (default, overridable)

- With a ticket: the ticket ID only, such as `ABC-123`. Keep it short: a branch name can end up in build labels and image tags.
- With no ticket: a short kebab-case summary.
- A branch for a manual test of another branch: `<branch>-test`.

Normally overridden in: repository.

### git.backup-branch  (default, overridable)

Before you rewrite the history of a branch (a rebase, a squash), create `backup/<branch>-pre<rebase|squash>-<short-sha>`. Use a branch, not a tag. After the rewrite, show that the content matches the backup with `git diff`.

Normally overridden in: repository.

### git.update-strategy  (default, overridable)

Bring a branch up to date by rebasing it onto the remote main branch. Never merge main into the branch. Push the result with `--force-with-lease`. The `rebase-branch` skill holds the steps.

Normally overridden in: repository.

### git.pr-title  (default, overridable)

- With a ticket: `<TICKET-ID> | <description>`.
- With no ticket: `<description>`.

The title has no commit type. A pull request holds commits of different types, so no single type describes it. Do not copy a commit subject. Update the title when the scope changes.

Normally overridden in: repository.

### git.pr-template  (default, overridable)

Choose the template for a pull request body in this order. Use the first that exists:

1. A template in the repository, read from the remote main branch (for example `.github/PULL_REQUEST_TEMPLATE.md` or `.github/PULL_REQUEST_TEMPLATE/`). When it offers several, choose the one that matches the change.
2. The global defaults in the `open-pr` skill: `templates/bug.md` for a bug fix, `templates/feature.md` for every other change.

Keep the headings in their order and fill each section. Delete a section only when the template marks it as deletable.

Normally overridden in: workspace, to name a shared template source.

### git.pr-draft  (default, overridable)

Open every pull request as a draft. The user marks it ready. Mark a draft ready only when the user says so.

Normally overridden in: repository.

### git.pr-ticket-link  (default, overridable)

Write the ticket in a pull request body as a markdown link. The text is the bare ticket ID, and the target is `tracker.ticket-url`: `[ABC-123](<url>)`. Never write the raw URL as the text, or the ID with no link. Write every ticket ID on the code host in this form, also in comments.

Normally overridden in: workspace.

### git.stacked-prs  (default, overridable)

Branch from main. Stack a branch on another only for a real dependency. Use the stack feature of the code host where it has one, not only a change of base branch. When the lower branch merges, rebase the upper one onto main (`git.update-strategy`).

Normally overridden in: workspace.

## Principles for pull request bodies

- Describe only the change that merges. Leave out approaches that you tried and dropped.
- Keep the evidence true of the branch now. After a rebase or new commits, replace stale runs. Do not label rows "before" and "after".
- Add an aside only when it changes what somebody does.
- Write no closing keyword (`close`, `fix`, `resolve` in any form, then `#N`) unless the pull request must close that item on merge. The code host acts on it also inside a condition. Write "check #51 after the merge".
- Write `#N` only for a pull request or issue of the same repository. For another repository, write `owner/repo#N`. Never write a build or list number as `#N`.
- When two pull request bodies refer to each other, open both first, then edit each body to add the real number.
- Before an outward write reads a file, write the file in its own step and check it: not empty, and with the expected headings.
- After any push, compare `git rev-parse HEAD` with the remote branch and with the head commit of the pull request.
