# ai-skills

Reusable agent skills (`SKILL.md`) for **OpenCode**, **Claude Code**,
**LibreChat**, and any other tool that follows the open Agent Skills format.

One source of truth: every skill lives in [`skills/`](skills/) as a folder
containing a `SKILL.md`. Install it once per tool — no per-tool copies to
keep in sync.

## Catalog

| Skill | Description |
| --- | --- |
| [ai-memory-durable-pages](skills/ai-memory-durable-pages/SKILL.md) | Use this skill for any explicit wiki mutation in ai-memory: saving durable or time-bounded project knowledge, recording a rule or… |
| [ai-memory-handoff](skills/ai-memory-handoff/SKILL.md) | Use this skill for any request whose goal is session continuity across agents or time: finding a pending handoff, resuming previous… |
| [ai-memory-learning-maintenance](skills/ai-memory-learning-maintenance/SKILL.md) | Use this skill for any ai-memory knowledge-base maintenance request: consolidating observations, reviewing session lessons, proposing… |
| [ai-memory-messaging](skills/ai-memory-messaging/SKILL.md) | Use this skill for cross-project agent-to-agent messaging: sending a request to another project's inbox, checking or popping this… |
| [ai-memory-retrieval](skills/ai-memory-retrieval/SKILL.md) | Use this skill for any request whose goal is read-only retrieval from ai-memory: project history, prior context, decisions, rules,… |
| [ai-memory-routing-install](skills/ai-memory-routing-install/SKILL.md) | Use this skill for any request to install, refresh, repair, inspect, or remove ai-memory's agent-facing routing: managed instruction… |
| [ask-matt](skills/ask-matt/SKILL.md) | Ask which skill or flow fits your situation |
| [code-review](skills/code-review/SKILL.md) | Review the changes since a fixed point (commit, branch, tag, or merge-base) along two axes: Standards (does the code follow this repo's… |
| [codebase-design](skills/codebase-design/SKILL.md) | Shared vocabulary for designing deep modules |
| [conventional-commits](skills/conventional-commits/SKILL.md) | Write conventional commit messages from the staged diff. |
| [diagnosing-bugs](skills/diagnosing-bugs/SKILL.md) | Diagnosis loop for hard bugs and performance regressions |
| [domain-modeling](skills/domain-modeling/SKILL.md) | Build and sharpen a project's domain model |
| [find-skills](skills/find-skills/SKILL.md) | Helps users discover and install agent skills. Use when the user asks to find or install a skill, or asks whether one exists for a task. |
| [frontend-design](skills/frontend-design/SKILL.md) | Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one |
| [grill-me](skills/grill-me/SKILL.md) | A relentless interview to sharpen a plan or design |
| [grill-with-docs](skills/grill-with-docs/SKILL.md) | A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go |
| [grilling](skills/grilling/SKILL.md) | Grill the user relentlessly about a plan, decision, or idea |
| [implement](skills/implement/SKILL.md) | Implement a piece of work based on a spec or set of tickets |
| [implement-spec](skills/implement-spec/SKILL.md) | Implement the result of /to-spec and /to-tickets in code |
| [improve-codebase-architecture](skills/improve-codebase-architecture/SKILL.md) | Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick |
| [pr](skills/pr/SKILL.md) | Use when writing a PR body |
| [prototype](skills/prototype/SKILL.md) | Build a throwaway prototype to answer a design question |
| [research](skills/research/SKILL.md) | Investigate a question against high-trust primary sources and capture the findings as a Markdown file in the repo |
| [retro](skills/retro/SKILL.md) | Conduct a retrospective on a coding session |
| [setup-matt-pocock-skills](skills/setup-matt-pocock-skills/SKILL.md) | Configure this repo for the engineering skills: set up its issue tracker, triage label vocabulary, and domain doc layout |
| [tdd](skills/tdd/SKILL.md) | Test-driven development |
| [teach](skills/teach/SKILL.md) | Teach the user a new skill or concept, within this workspace |
| [to-questionnaire](skills/to-questionnaire/SKILL.md) | Turn a decision you can't fully answer into a questionnaire for someone else to fill in |
| [to-spec](skills/to-spec/SKILL.md) | Turn the current conversation into a spec and publish it to the project issue tracker: no interview, just synthesis of what you've… |
| [to-tickets](skills/to-tickets/SKILL.md) | Break a plan, spec, or the current conversation into a set of tracer-bullet tickets, each declaring its blocking edges, published to the… |
| [triage](skills/triage/SKILL.md) | Move issues and external PRs through a state machine of triage roles, categorise, verify, grill if needed, and write agent-ready briefs |
| [ux-frontend](skills/ux-frontend/SKILL.md) | Product UX, usability, accessibility (WCAG 2.1 AA), forms, UI states (loading/empty/error/edge cases), and UX audits for web apps and… |
| [wait-what](skills/wait-what/SKILL.md) | Stop. That last message did not land: re-pitch it |
| [wayfinder](skills/wayfinder/SKILL.md) | Plan a huge chunk of work (more than one agent session can hold) as a shared map of decision tickets on your issue tracker, and resolve… |
| [wizard](skills/wizard/SKILL.md) | Generate an interactive bash wizard that walks a human through steps only they can perform |
| [writing-for-agents](skills/writing-for-agents/SKILL.md) | Writing documents for agents |
| [_template](skills/_template/SKILL.md) | Starting point for a new skill (not installed). |

Tool-specific frontmatter (imported verbatim, kept for user-invoked behaviour):
`ask-matt`, `grill-me`, `grill-with-docs`, `implement`, `implement-spec`,
`improve-codebase-architecture`, `retro`, `setup-matt-pocock-skills`,
`teach` (`argument-hint`), `to-questionnaire`, `to-spec`, `to-tickets`,
`triage`, `wait-what`, `wayfinder` use `disable-model-invocation`.

## Quick start

```sh
git clone https://github.com/brunosoareswl/ai-skills.git
cd ai-skills

# Install all skills into ~/.agents/skills (default: shared across OpenCode and other agents, via symlinks)
./scripts/install.sh

# Install into ~/.agents/skills and ~/.claude/skills (for Claude Code too)
./scripts/install.sh --agents --claude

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
