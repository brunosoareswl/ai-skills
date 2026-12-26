---
name: conventional-commits
description: "Use when writing a git commit message. Writes a conventional commit (type(scope): summary) from the staged diff."
license: MIT
---

# Conventional Commits

Write one commit message that describes the staged changes accurately and
concisely.

## Instructions

1. Run `git status` and `git diff --cached` to see exactly what is staged.
   If nothing is staged, say so and stop — do not commit unstaged work.
2. Pick the type from the change, not from the files:
   - `feat` — new user-facing behavior
   - `fix` — bug fix
   - `docs` — documentation only
   - `refactor` — behavior-preserving restructure
   - `test` — adding or fixing tests
   - `chore` — tooling, config, dependencies, maintenance
   - `perf` — performance improvement
   - `build` / `ci` — build system or CI changes
3. Add a scope in parentheses when the change is clearly localized
   (e.g. `api`, `web`, `db`). Omit it for cross-cutting changes.
4. Write the summary in imperative mood, lowercase, no trailing period,
   at most 72 characters: `feat(api): add pagination to /users`.
5. If the change needs context (why, not what), add a body separated by
   a blank line. Keep lines under 72 characters.
6. Use `!` after the type/scope (`feat(api)!:`) or a `BREAKING CHANGE:`
   footer only for breaking changes.
7. Commit with the message you wrote. Do not use `--no-verify` or
   amend unless the user explicitly asks.

## Examples

```
feat(auth): add password reset flow
fix(db): handle null timestamps in import
docs(readme): document local setup
chore(deps): bump express to 5.x
```
