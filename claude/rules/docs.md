# Documentation

### docs.format  (default, overridable)

Use the docs format and location that the repository already uses. When you edit a page, match the pages around it: they are the source of truth. Before you add a new instance of something the repository has many of, find its contributor guide and follow it.

Normally overridden in: workspace.

### docs.location  (default, overridable)

- Put explanation in the docs of the repository, not in code comments.
- A page about one repository lives in that repository. A page about several lives in the shared docs of the workspace.
- Keep the README short. Put the real content in the docs.

Normally overridden in: workspace.

### docs.repo-links  (default, overridable)

When a page names a repository in prose, write it as a link to the repository, with the name in backticks as the link text. Leave a literal value alone: a tag, a bucket name, a glob, a source block, a cross-reference coordinate.

Normally overridden in: workspace, with the link form of its code host.

### docs.decision-records  (default, overridable)

Default location: none, must be set. A decision record holds only the decisions. Remove each sentence that is not true once the decision is fully implemented. Never edit an accepted record: supersede it. Never reuse a number.

Normally overridden in: workspace.

### docs.build-check  (default, overridable)

When the repository has a docs build, run it with warnings as failures before you ask for review. A build that passes with logged errors is not a pass.

Normally overridden in: repository, with the command.

## Principles

- **Headings.** A heading is a short subject. Never write "Title: explanation" or "Title (a, b, c)". Put the explanation in the text below it.
- **Link, do not restate.** When a page depends on a rule that another page holds, link to that section. Do not quote it or paraphrase it. Text that must render in two places goes in one shared fragment, included in both.
- **Show code from its source.** Include the real file, or a marked region of it. Never paste a copy. Write a new example only when no file holds the code.
- **Document a limit only if it bites.** Name a limit or a failure mode only when crossing it changes what a reader does.
- **Docs commands.** Write commands in docs in the form a reader of that repository runs, even when your own machine differs.
