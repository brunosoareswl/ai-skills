# LibreChat

LibreChat stores skills server-side (in its database), not in local
folders, and uses the same `SKILL.md` format as the other tools here.
There is no `install.sh` target for LibreChat — install from this repo
in the UI.

## Install

1. Open **Skills** in the sidebar and choose **Install from GitHub**.
2. Pick this repository (`brunosoareswl/ai-skills`) and the skill folder
   under `skills/`.

Alternatives:

- **Import from file**: zip the skill folder and upload it
  (Skills → Import from file; `.md`, `.zip`, or `.skill`):

  ```sh
  cd skills/conventional-commits && zip -r ../../conventional-commits.zip . && cd -
  ```

- **Create by hand**: Skills → New skill, and paste the frontmatter
  `name`/`description` and the `SKILL.md` body.

Admins can also sync skills from disk or GitHub at deploy time — see
the LibreChat "Skills" / "Skill Sync" docs.

## Use

- Pick a skill with `$` in the chat box (or the `+` menu), or let the
  model choose one that matches the `description`.
- In Agent Builder, set the agent's Skills to **Off**, **All**, or
  **Selected** (only the listed skills).

## Format notes

- `name`: kebab-case, ≤ 64 chars, unique. Names starting with
  `anthropic-` or `claude-` are reserved.
- `description`: put the trigger phrases first and keep it under 250
  characters — catalog entries are truncated there.
- Keep `SKILL.md` lean; `references/`, `scripts/`, and `templates/`
  folders beside it are bundled with the skill.
