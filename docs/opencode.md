# OpenCode

OpenCode discovers `SKILL.md` files in these locations:

| Scope | Path |
| --- | --- |
| Global | `~/.config/opencode/skills/<skill>/SKILL.md` |
| Global (compatibility) | `~/.claude/skills/`, `~/.agents/skills/` |
| Project | `.opencode/skills/<skill>/SKILL.md` |
| Project (compatibility) | `.claude/skills/`, `.agents/skills/` |

So installing into `~/.claude/skills` (for Claude Code) already makes the
skill visible to OpenCode — one install can serve both.

## Install

```sh
# Global, via symlink (default) — edits in this repo take effect immediately
./scripts/install.sh --opencode

# Project-local
./scripts/install.sh --opencode --project ../my-project
```

Or point OpenCode at this repo directly with the `skills` array in
`opencode.json`:

```jsonc
{
  "skills": ["~/IT/GitHub/ai-skills/skills"]
}
```

## Use

OpenCode advertises skills with a `description` to the model, which loads
one with the `skill` tool when it matches the request. Invoke manually
with `@<skill-id>` in the prompt, e.g. `@conventional-commits`.

The skill ID comes from the path, not the frontmatter `name` — keep both
identical (lowercase kebab-case).
