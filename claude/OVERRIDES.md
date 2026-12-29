# Override key registry

A reference for people. Claude does not load this file. Each key is defined in one rules file under `rules/`. Override a key in a higher layer with `### Override: <key>`, and add "extends" to keep the default as well.

Layers: W workspace `CLAUDE.md`, R repository `CLAUDE.md`, L `CLAUDE.local.md`.

## workflow.* (`rules/workflow.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| workflow.worktrees | Each change in its own worktree and branch, outside the main checkout | Where edits happen | R | "Edit in the main checkout. Nobody else works in this repository." |
| workflow.worktree-setup | Install the repository's git hooks before the first commit; check the pull request is open before you reuse a worktree | Setup of a new clone or worktree | W | "Run `<hook install command>` in each new worktree." |
| workflow.ask-vs-proceed | Proceed on local work you can undo; ask before anything that leaves the machine or is hard to undo | When to ask | W | "(extends) Rebuild the local cluster without asking." |
| workflow.read-before-recommend | Read the source in this session before you state a fact; check remote main, not a local checkout | Evidence before a design or decision | W | "(extends) List the decision records before a naming choice." |
| workflow.definition-of-done | Merged, every definition-of-done item checked, docs updated | When work is done | W | "Done also needs a deploy of main." |
| workflow.test-state | Leave test state in place for the user to verify | Clean-up after a test | R | "Remove the test state at the end of each test." |
| workflow.ignores-expire | Vulnerability ignores expire; way-of-working ignores are permanent | Scanner ignores | R | "Record each ignore in `SECURITY.md`." |

## tracker.* (`rules/tracker.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| tracker.system | none | The tracker, the project, and the pick-up steps | W | "Plane, project LODESTAR. To pick a ticket up: ..." |
| tracker.ticket-id-pattern | `[A-Z][A-Z0-9]*-[0-9]+` | The form of a ticket ID | W | "`#[0-9]+` (issue numbers)" |
| tracker.ticket-url | none, `<TICKET_URL_TEMPLATE>` | The URL of a ticket | W | "`https://<host>/browse/<TICKET-ID>/`" |
| tracker.read-first | Read the description, every comment and the relations first; stop on an open blocker | Before work on a ticket | W | "(extends) Read each related ticket in another project." |
| tracker.body-changes | Edit the body before work starts; comment after | Changes to a ticket | W | "Edit the body until the ticket is in review." |

## git.* (`rules/git.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| git.commit-format | `<TICKET-ID> \| <type>(<scope>)!: <subject>`, or `<type>(<scope>)!: <subject>` with no ticket; subject line only | Commit messages on a feature branch | R | "`[ABC-123] Summary`, ticket from the branch name." |
| git.commit-types | build, chore, ci, docs, feat, fix, perf, refactor, revert, style, test | Allowed commit types | R | "(extends) `deps`." |
| git.commit-signing | Sign every commit, SSH or GPG | Signing | L | "(extends) Sign with the key at `<path>`." |
| git.attribution | No AI attribution anywhere | Attribution lines | W | "Self-review comments carry attribution." |
| git.branch-naming | Ticket ID only, or a short kebab-case summary; `<branch>-test` for a test branch | Branch names | R | "`feature/<TICKET-ID>-<slug>`" |
| git.backup-branch | `backup/<branch>-pre<rebase\|squash>-<short-sha>` | Backup before a history rewrite | R | "No backup branch. Use the reflog." |
| git.update-strategy | Rebase onto remote main, push with `--force-with-lease`; never merge main in | Updating a branch | R | "Merge main into the branch. Never rewrite pushed history." |
| git.pr-title | `<TICKET-ID> \| <description>`, or `<description>`; no type | Pull request titles | R | "Use the commit subject when the branch has one commit." |
| git.pr-template | The repository's own template on remote main; else the `open-pr` skill's `feature.md` or `bug.md`; every section in order | Pull request bodies | W | "Fetch the template from `<org>/.github` each time." |
| git.pr-draft | Open as a draft; the user marks it ready | Initial pull request state | R | "Open ready for review." |
| git.pr-ticket-link | `[<TICKET-ID>](<tracker.ticket-url>)` | Ticket links on the code host | W | "Write `Closes #<n>` for an issue in this repository." |
| git.stacked-prs | Stack only on a real dependency; use the code host's stack feature | Dependent branches | W | "Never stack. Wait for the lower branch to merge." |

## test.* (`rules/testing.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| test.command | none: the repository's documented command | How to run the tests | R | "`npm test`" |
| test.coverage | no threshold | Coverage expectation | R | "90% line and branch." |
| test.required | Regression test for a fix, shown failing on main; tests and how-to-test steps for a feature | When tests are needed | R | "No test suite. A validate and a plan are the check." |

## style.* (`rules/code-quality.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| style.punctuation | No em dashes; no sentence opens with Because, And or But | House punctuation | R | "(extends) No exclamation marks." |
| style.prose | ASD-STE100, STE-flavoured, with the `asd-ste100` skill | Docs prose | W | "Plain English. Do not apply STE." |
| style.comments | Comments explain why; none in config files except structural markers | Code and config comments | R | "(extends) No comments in `.tf` files." |
| style.shell-in-code | Multi-line strings, one statement per line, a string builder for conditional parts | Shell commands built in code | R | "Groovy: a `\"\"\"` GString with `stripIndent()`." |
| style.long-flags | Long-form commands and flags in anything committed | Command style | R | "Short flags are fine in examples." |
| style.lint-format | One tool lints and formats where it can; hooks format, CI checks | Linter and formatter split | R | "Spotless formats, CodeNarc lints, its layout rules off." |
| style.file-naming | A role marker goes between dots: `<name>.<role>.<ext>` | File names | R | "Use a `_generated` suffix, which the build tool expects." |

## docs.* (`rules/docs.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| docs.format | The repository's existing format and location; match neighbours | Docs format | W | "AsciiDoc in Antora under `docs/`, one sentence per line." |
| docs.location | Explanation in docs, not comments; a page lives in the repository it describes | Where docs go | W | "Shared pages go in `<docs-repo>`." |
| docs.repo-links | A repository named in prose is a link to it, name in backticks | Repository mentions | W | "`https://github.com/<org>/<repo>[\\`<repo>\\`]`" |
| docs.decision-records | Location none; decisions only; supersede, never edit | Decision records | W | "In `<repo>` at `<path>`, `NNNN-title.adoc`." |
| docs.build-check | Run the docs build with warnings as failures before review | Docs verification | R | "`<docs build command>`" |

## tooling.* (`rules/tooling.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| tooling.cli-over-scripts | A standard CLI tool before a script: `jq`, `yq`, `rg` or `grep`, `sed` or `awk`; never Python for one-off work; a tool a skill ships is allowed | Commands Claude runs | R | "(extends) `xmlstarlet` for the XML files here." |

## comms.* (`rules/comms.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| comms.draft-format | A blockquote laid out as posted, then what happens on approval | Drafts for approval | W | "Show drafts as a fenced block." |
| comms.self-post-format | A fenced code block between `---` lines, plain URLs | Messages the user posts | W | "Slack: plain code block, no blockquote." |

## paths.* (`rules/paths.md`)

| Key | Default | Description | Layer | Example override |
| --- | --- | --- | --- | --- |
| paths.workspace-root | none, `<WORKSPACE_ROOT>` | The directory of a workspace | L | "`<home>/Documents/<workspace>`" |
| paths.worktree-root | none, `<WORKTREE_ROOT>` | Where new worktrees go | L | "`<home>/worktrees`" |
| paths.secrets-file | none, `<SECRETS_FILE>` | The credentials file of a workspace | L | "`<WORKSPACE_ROOT>/mise.local.toml`" |
| paths.dotfiles | none, `<DOTFILES_DIR>` | The dotfiles checkout | L | "`<home>/.config`" |
