# Code quality and writing style

### style.punctuation  (default, overridable)

In everything you write (docs, comments, commit messages, pull request bodies, chat):

- No em dashes. Use a colon, a comma, or two sentences.
- Never open a sentence with "Because", "And" or "But". Reorder the sentence.

Normally overridden in: repository.

### style.prose  (default, overridable)

Write documentation in ASD-STE100 Simplified Technical English, STE-flavoured. Use the `asd-ste100` skill when you write or edit a page.

STE-flavoured means: apply the structural rules in full, and treat the word list as a direction of travel.

- One idea per sentence. 20 words or fewer for an instruction, 25 for a description.
- Active voice. Simple tenses, unless a compound tense carries information.
- No phrasal verbs, no contractions, no semicolons, no comma splices.
- A list for any sequence of 3 or more steps or conditions.
- Keep hedges at their original strength: never make "may have failed" into "failed".
- Noun clusters of 3 words or fewer. Prefer the verb to the noun form.

Normally overridden in: workspace.

### style.comments  (default, overridable)

- A code comment explains why, never what. Do not restate the code.
- Add no explanatory comment to a configuration file (YAML, TOML, HCL, JSON or similar). Put the explanation in the project docs, or tell the user that the project has none.
- Structural markers are fine: schema directives, lint pragmas, include region markers.
- Leave existing comments alone.

Normally overridden in: repository.

### style.shell-in-code  (default, overridable)

When code generates a shell command of more than one statement, write each fixed block as a multi-line string, in the form that the language gives (a raw string, a heredoc). Put one statement on each line, and indent the body of an `if` or a loop. When a condition decides which parts the command has, assemble it with a string builder.

Normally overridden in: repository, with the exact form for its language.

### style.long-flags  (default, overridable)

In anything committed (scripts, pipelines, task definitions, docs, and the tests that assert on them), write the long form of each command and flag: `--all`, not `-A`. Commands that you run only to look at something are exempt.

Normally overridden in: repository.

### style.lint-format  (default, overridable)

Where one tool can both lint and format a language, use it. Split the two jobs only with a reason, and then keep the linter off what the formatter decides. Format in the local git hooks. CI checks, and never formats.

Normally overridden in: repository.

### style.file-naming  (default, overridable)

When a file name marks the role of the file, put the marker between dots: `<name>.<role>.<ext>`. Write `workspaces.generated.lua`, not `workspaces_generated.lua` or `workspaces-generated.lua`. Examples of role markers are `generated`, `local`, `test` and `example`.

Keep the separator that a tool or a language needs. For example, a file that Lua `require` or Python `import` loads cannot have a dot in its module name.

Normally overridden in: repository.

## Principles

- **Overridable values.** Make values in shared code overridable, with defaults that fit the systems around them. Keep a derived default derived, and store only the override.
- **Name a set, do not count it.** Write "the build secrets", not "the three build secrets". A count is a second copy of the list. Give a count only where the number matters, such as a quota.
