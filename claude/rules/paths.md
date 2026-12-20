# Local paths

These keys have no global value. Set each one in a `CLAUDE.local.md`. When a task needs a key that has no value, ask for it, then suggest that the user adds it to `CLAUDE.local.md`.

### paths.workspace-root  (default, overridable)

Default: none, must be set locally. The directory that holds the repositories of a workspace: `<WORKSPACE_ROOT>`.

Normally overridden in: local.

### paths.worktree-root  (default, overridable)

Default: none, must be set locally. The directory under which new worktrees go (`workflow.worktrees`): `<WORKTREE_ROOT>`. Choose a location that survives a reboot.

Normally overridden in: local.

### paths.secrets-file  (default, overridable)

Default: none, must be set locally. The file that holds the credentials of a workspace: `<SECRETS_FILE>`. The Secrets invariant applies to it.

Normally overridden in: local.

### paths.dotfiles  (default, overridable)

Default: none, must be set locally. The checkout of the dotfiles repository that holds this configuration: `<DOTFILES_DIR>`. Change the global configuration only in a worktree of it.

Normally overridden in: local.
