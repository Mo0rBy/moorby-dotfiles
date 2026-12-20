# Tooling

Tool choices are project-specific, so they belong in workspace and repository files. This file holds one rule for the commands that you run.

### tooling.cli-over-scripts  (default, overridable)

Use a simple, standard CLI tool before you write a script or a program.

- `jq` for JSON, `yq` for YAML.
- `rg` or `grep` to search.
- `sed` or `awk` to change text.

Never use Python for parsing or for a one-off task, in commands or in files you write. When no CLI tool can do the job, ask.

A tool that an installed skill or plugin ships, and tells you to run, is allowed in any language. For example, run the `asd-ste100` linter. Do not write a new script to extend or replace it.

Normally overridden in: repository, only with "extends", to add a tool for a file type of that repository.
