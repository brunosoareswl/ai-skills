# AGENTS.md — ai-skills

This repo holds portable agent skills. `skills/<kebab-case>/SKILL.md` is the
single source of truth for each skill; tool-specific folders
(`.opencode/`, `.claude/`, `~/.config/opencode/`, ...) are install targets,
never edited directly.

Rules:

- Frontmatter stays portable: `name`, `description`, `license`,
  `compatibility`, `metadata`, `allowed-tools`. Tool-specific fields only
  for skills explicitly marked tool-specific in the README catalog.
- `name` must match the folder name (lowercase kebab-case, ≤ 64 chars).
  `description` is trigger-first and ≤ 250 characters.
- No secrets or personal data anywhere in the repo.
- After adding or changing a skill, update the catalog in `README.md`
  and run `./scripts/validate.sh` (and `./scripts/install.sh` if you
  want to test it locally).
- Commit messages: `type(scope): summary`, e.g. `feat(skill): add ...`.
