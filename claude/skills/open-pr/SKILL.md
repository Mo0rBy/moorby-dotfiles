---
name: open-pr
description: Open a draft pull request for the current feature branch, with the title, body and ticket link that the configured conventions require, and check the body before it is sent. Use when the user asks to open, create or raise a pull request, or to push a branch for review.
---

# Open a pull request

Each step names the key that decides its value. Read the effective value of each key from the loaded instructions. A workspace or repository override wins over the global default.

## 1. Check the branch

- The branch is a feature branch, not the main branch.
- The commits follow `git.commit-format` and `git.commit-types`.
- The branch is up to date with its base (`git.update-strategy`). If not, run the `rebase-branch` skill first.
- The tests pass (`test.command`), and the change has the tests that `test.required` asks for.
- The docs build passes, when the repository has one (`docs.build-check`).

## 2. Find the ticket

Take the ticket ID from the branch name, with `tracker.ticket-id-pattern`. When `tracker.system` is none, the pull request has no ticket.

## 3. Write the title

Use `git.pr-title`.

## 4. Write the body

1. Get the template that `git.pr-template` gives. Fetch a remote template each time, so that a change to it applies at once. When the effective value falls back to the global defaults, read `templates/bug.md` (a bug fix) or `templates/feature.md` (any other change) in this skill's directory.
2. Fill every section, in order.
3. Write the ticket as `git.pr-ticket-link` gives.
4. Follow the principles for pull request bodies in `rules/git.md`.
5. Follow `git.attribution`.
6. When this pull request refers to another one that is not open yet, open that one first, then add its real number.

Write the body to a file in its own step. Then check the file in a separate command:

- It is not empty, and it holds each heading of the template in order.
- It has no attribution line that `git.attribution` forbids.
- It has no closing keyword that you did not intend.

## 5. Open it

Push the branch. Open the pull request with the CLI of the code host, with the title and the body file, in the state that `git.pr-draft` gives. For a stacked branch, follow `git.stacked-prs`.

## 6. Link and report

- If the workspace links pull requests on the ticket, do it now. Any change of ticket state follows `workflow.ask-vs-proceed`.
- Give the pull request URL on its own line.
- Say which checks you ran and which you did not.
