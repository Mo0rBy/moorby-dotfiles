# Ticket tracker

How work items link to the code. These keys name no tracker. A workspace sets the system and its details.

### tracker.system  (default, overridable)

Default: none. A workspace that tracks work sets the tracker, the project, and the steps to pick a ticket up. With no tracker set, skip the ticket steps of every procedure.

Normally overridden in: workspace.

### tracker.ticket-id-pattern  (default, overridable)

Default: `[A-Z][A-Z0-9]*-[0-9]+`, for example `ABC-123`. Take the ticket ID from the branch name or the commit subjects. Do not ask for it.

Normally overridden in: workspace.

### tracker.ticket-url  (default, overridable)

Default: none, must be set. The URL of a ticket, with `<TICKET-ID>` as the placeholder: `<TICKET_URL_TEMPLATE>`. `git.pr-ticket-link` uses it.

Normally overridden in: workspace.

### tracker.read-first  (default, overridable)

Before you write anything for a ticket, read its description, every comment and its relations. Decisions are often recorded in comments, not in the description. Treat a comment as binding unless the user says otherwise.

- A ticket that a blocker relation names, and that is not done, blocks the work. Stop and name it.
- A dependency that the ticket text mentions is a blocker until shown otherwise.
- When the ticket builds on another ticket's branch, read that ticket's pull request bodies first.

Normally overridden in: workspace, to add tracker-specific steps.

### tracker.body-changes  (default, overridable)

Before work on a ticket starts, edit its description. After work starts, record a change to its description or its definition of done in a comment.

A design sketched in a new ticket is provisional. Say in the ticket that it is decided when the work starts.

Normally overridden in: workspace.
