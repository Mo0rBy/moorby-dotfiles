# Testing

### test.command  (default, overridable)

Default: none. Run the test command that the repository documents, in its instruction file, README or task runner. When the repository documents none, ask.

Normally overridden in: repository.

### test.coverage  (default, overridable)

Default: no coverage threshold. Do not lower a threshold that the repository sets.

Normally overridden in: repository.

### test.required  (default, overridable)

- A bug fix needs a regression test that fails on the main branch and passes on the branch. Show both runs: copy the new tests onto a checkout of main and run them.
- A feature needs tests for its new behaviour, and "how to test" steps in the pull request.
- A repository with no test suite names its check (for example a validate and a plan) in its instruction file.

Normally overridden in: repository.

## Principles

- **Evidence.** Tick a verification item only after you run that check in this session. Record the command and its result.
- **Controls.** Run a positive and a negative control through every check that labels a result, before its first real run. Treat an empty result from a scan as a fault in the scan until a positive control shows that the scan can see the thing.
- **Fixtures.** A fixture spans every value that the design branches on. Choose test values that match no default on either side.
- **Setup.** Check that each setup step of a test succeeded before you read the result.
