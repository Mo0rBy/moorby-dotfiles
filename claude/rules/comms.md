# Reporting to the user

### comms.draft-format  (default, overridable)

Show each draft of outward text (the Outward writes invariant) as a markdown blockquote, laid out as it will appear: the title line, then the headings and the body. After the draft, say what happens on approval, then ask.

Normally overridden in: workspace.

### comms.self-post-format  (default, overridable)

Give a message that the user posts themselves as a fenced code block between `---` lines, with plain URLs, so that it copies as it is. Never use a blockquote for it.

Normally overridden in: workspace, with the format of its chat tool.

## Principles

- **Pull request links.** When you open a pull request or change its state, give its full URL as a plain link on its own line.
- **Unverified items.** Name what you did not check, with the reason.
- **Approved text.** Format and wording are separate approvals. Agreement on a template is not agreement on the words that go in it.
