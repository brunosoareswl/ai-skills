#!/usr/bin/env bash
# Validate skills/*/SKILL.md frontmatter against the repo conventions.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

python3 - "$REPO_ROOT/skills" <<'PY'
import pathlib, re, sys

skills_dir = pathlib.Path(sys.argv[1])
errors, warnings = [], []

for path in sorted(skills_dir.glob("*/SKILL.md")):
    skill = path.parent.name
    if skill.startswith(("_", ".")):
        continue
    text = path.read_text(encoding="utf-8").splitlines()
    if not text or text[0].strip() != "---":
        errors.append(f"{skill}: frontmatter must start on line 1 with ---")
        continue
    try:
        end = text.index("---", 1)
    except ValueError:
        errors.append(f"{skill}: frontmatter is not closed with ---")
        continue
    fields = {}
    for line in text[1:end]:
        m = re.match(r"^([A-Za-z-]+):\s*(.*)$", line)
        if m:
            fields[m.group(1).lower()] = m.group(2).strip().strip('"').strip("'")
    if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", skill) or len(skill) > 64:
        errors.append(f"{skill}: folder name must be kebab-case, <= 64 chars")
    if fields.get("name") != skill:
        errors.append(f"{skill}: frontmatter name '{fields.get('name')}' must match the folder name")
    if not fields.get("description"):
        errors.append(f"{skill}: missing description")
    elif len(fields["description"]) > 1024:
        errors.append(f"{skill}: description exceeds 1024 chars")
    elif len(fields["description"]) > 250:
        warnings.append(f"{skill}: description is {len(fields['description'])} chars (> 250; LibreChat truncates catalog entries)")
    if "when_to_use" in fields or "context" in fields or "hooks" in fields:
        warnings.append(f"{skill}: uses tool-specific frontmatter — mark it as tool-specific in the README catalog")

for w in warnings:
    print(f"warning: {w}")
if errors:
    for e in errors:
        print(f"error: {e}", file=sys.stderr)
    sys.exit(1)
print("OK: all skills valid")
PY
