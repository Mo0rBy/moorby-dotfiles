# Tooling

Tool choices are project-specific, so they belong in workspace and repository files. This file holds one rule for the commands that you run.

### tooling.cli-over-scripts  (default, overridable)

Use a simple, standard CLI tool before you write a script or a program.

- `jq` for JSON, `yq` for YAML.
- `rg` or `grep` to search.
- `sed` or `awk` to change text.

Never use Python for parsing or for a one-off task, in commands or in files you write. When no CLI tool can do the job, ask.

Normally overridden in: repository, only with "extends", to add a tool for a file type of that repository.
