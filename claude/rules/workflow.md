# Workflow

How to plan, scope and finish work, and when to ask.

### workflow.worktrees  (default, overridable)

Make every change to a tracked file in a separate worktree, on its own branch, outside the main checkout of the repository. Other sessions, agents and the user work in that checkout at the same time.

- Run `git worktree list` first. Reuse the worktree that already holds the branch.
- Create a new worktree under `paths.worktree-root`. The `/new-worktree` command does this.
- Never edit, reset, stash or check out in the main checkout, unless the user names that checkout.
- Files that git ignores, such as `*.local` files, are the exception: write them where the tool reads them.

Normally overridden in: repository, for a repository that nobody else works in.

### workflow.worktree-setup  (default, overridable)

In each new clone or worktree, install the git hooks of the repository before the first commit, and check that the commit hook exists. A fresh clone has no hooks.

Before you edit in an existing worktree, check that its pull request is still open and compare the branch with the main branch. A merged or closed pull request needs a new branch from main.

Normally overridden in: workspace, with the install command.

### workflow.ask-vs-proceed  (default, overridable)

- Proceed without asking on local work that you can undo: reading, editing in a worktree, local builds and tests, local commits.
- Ask before each step that leaves the machine or is hard to undo: a push, a state change of a ticket or pull request, a merge, a deletion of something you did not create.
- Ask when two instructions disagree, or when a request matches more than one item.

Normally overridden in: workspace, to list the steps the user allows without asking.

### workflow.read-before-recommend  (default, overridable)

Before a design, a decision or a brief for a subagent states a fact, read the source in this session and name it.

- For another repository, read its instruction file first, from the remote main branch (`git show origin/main:CLAUDE.md`). It does not load until you work inside it.
- State what another repository holds from the remote: `git fetch`, then `git grep` on `origin/main`. A local checkout can lag, so an empty local search is no evidence of absence.
- Before you state what an external system does, check it once with the interface that the sentence names: a read-only call, the pinned tool version, or the vendor documentation.
- Before a design names a command and a flag, run it once against a small fixture that reproduces the edge case.

Normally overridden in: workspace, to add the sources that the estate keeps (decision records, contributor guides).

### workflow.definition-of-done  (default, overridable)

Work is done when all of these are true:

- The pull request is merged.
- Each item of the ticket's definition of done is checked, with evidence.
- The docs that the change affects are updated in the same change.

A merge alone is not done.

Normally overridden in: workspace.

### workflow.test-state  (default, overridable)

Leave the state that a test created in place, so that the user can verify it. Give the reset step in the report. Run it only when the user asks, or when a merge replaces the state.

Normally overridden in: repository, where test state is cheap to recreate.

### workflow.ignores-expire  (default, overridable)

Give each ignore of a possible vulnerability an expiry date, so that the finding comes back in a later scan. Use the expiry option of the tool that reports it. If the tool has none, tell the user. Do not add a permanent ignore.

An ignore that records a way of working is permanent. Record its reason where the repository documents its ignores.

Normally overridden in: repository.

## Principles

- **Find the readers of a change.** Before a change alters a name, a label, a tag format or an output that other code reads, search every repository that could read it, and read each reader.
- **Apply a fix to every recipient.** When one change went into several repositories, apply the fix for a defect it caused to each of them.
- **Derived documents.** When you write a document from a list of source items, list each item and name the line that carries it. Say so for each item that you drop on purpose.
- **Measure the real environment.** Record the load and power state with a timing. Read the effective value of a setting in the target environment, not only the configured value.
