# ai-skills

Reusable agent skills (`SKILL.md`) for **OpenCode**, **Claude Code**,
**LibreChat**, and any other tool that follows the open Agent Skills format.

One source of truth: every skill lives in [`skills/`](skills/) as a folder
containing a `SKILL.md`. Install it once per tool — no per-tool copies to
keep in sync.

## Catalog

| Skill | Description |
| --- | --- |
| [conventional-commits](skills/conventional-commits/SKILL.md) | Write conventional commit messages from the staged diff. |
| [_template](skills/_template/SKILL.md) | Starting point for a new skill (not installed). |

## Quick start

```sh
git clone https://github.com/brunosoareswl/ai-skills.git
cd ai-skills

# Install all skills for OpenCode + Claude Code (global, via symlinks)
./scripts/install.sh

# Install only some skills, as real copies instead of symlinks
./scripts/install.sh --copy conventional-commits

# Install into a project instead of global folders
./scripts/install.sh --project ../my-project
```

LibreChat has no local skills folder — import a skill from this public
repo (Skills → Install from GitHub) or upload the folder. See
[docs/librechat.md](docs/librechat.md).

Per-tool details:

- [OpenCode](docs/opencode.md)
- [Claude Code](docs/claude-code.md)
- [LibreChat](docs/librechat.md)

## Adding a skill

1. Copy `skills/_template/` to `skills/<your-skill-name>/`.
2. Rename the folder to lowercase kebab-case (max 64 chars) and set the
   frontmatter `name` to exactly that.
3. Write a trigger-first `description` — the model uses it to decide when
   to load the skill. Keep it under 250 characters (LibreChat truncates
   catalog descriptions at 250).
4. Keep `SKILL.md` lean; put long material in `references/`, scripts in
   `scripts/`, and templates in `templates/`.
5. Add a row to the catalog table above and run `./scripts/validate.sh`.

## Conventions

- **Portable frontmatter only:** `name`, `description`, `license`,
  `compatibility`, `metadata`, `allowed-tools`. Tool-specific fields
  (e.g. Claude Code's `when_to_use`, `context`, `hooks`) only in skills
  that are explicitly tool-specific — say so in the catalog.
- **No secrets or personal data** in skills, scripts, or references.
- One skill = one focused workflow. If a skill grows past ~500 lines,
  split the detail into supporting files.
- Validate before committing: `./scripts/validate.sh`.
