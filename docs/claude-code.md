# Claude Code

Claude Code discovers `SKILL.md` files in these locations:

| Scope | Path |
| --- | --- |
| Personal | `~/.claude/skills/<skill>/SKILL.md` |
| Project | `.claude/skills/<skill>/SKILL.md` |

Symlinked skill folders are supported and read from their target.

## Install

```sh
# Global (personal), via symlink (default)
./scripts/install.sh --claude

# Project-local
./scripts/install.sh --claude --project ../my-project
```

## Use

Claude loads a skill automatically when the request matches its
`description`, or invoke it directly as a slash command:

```
/conventional-commits
```

## Portability note

Claude Code supports extra frontmatter fields and body features that
other tools do not (e.g. `when_to_use`, `disable-model-invocation`,
dynamic context injection with `` !`command` ``). This repo keeps skills
portable by default: if a skill needs a Claude-only feature, mark it
as Claude-specific in the README catalog and keep the portable version
separate.
