# rank skill — Developer Notes

## What this repo is

A Claude Code skill distributed as a GitHub repository. The core is `skills/rank/SKILL.md` — a markdown file with YAML frontmatter that Claude Code reads as a slash command.

## Output Language

Always respond in **German (Deutsch)** — every report, issue description, quick win, and recommendation.

## Skill location

```
skills/rank/
├── SKILL.md          # Main skill — entry point and routing logic
├── checks.md         # Detailed check rules (loaded on demand)
└── templates/
    ├── llms.md       # llms.txt spec + templates for all site types
    └── schema.md     # JSON-LD templates for all schema types
```

When installed, everything copies to `~/.claude/skills/rank/`.

## Design decisions

**No Node.js.** The original claude-rank required Node 18+ and npm. This skill uses only `curl`, `grep`, `find`, `cat`, and Claude's reasoning — available everywhere.

**`disable-model-invocation: true`.** This is an audit tool with side effects (writes files). Claude must not trigger it automatically when the user talks about SEO.

**Single skill, argument-based routing.** Instead of 12 separate command files, `$1` selects the mode. Keeps the skill discoverable and avoids the 1,536-char description truncation issue.

**Checks.md is separate.** The detailed check tables are in `checks.md` and referenced from `SKILL.md`. This keeps `SKILL.md` under 500 lines and lets Claude load the details only when it needs them.

**Templates are separate.** llms.txt and JSON-LD templates are in `templates/` — Claude reads them when generating files, not on every invocation.

## Editing the skill

- Edit `skills/rank/SKILL.md` for routing logic, check scoring, report format
- Edit `skills/rank/checks.md` for adding/changing individual checks
- Edit `skills/rank/templates/*.md` for new schema types or llms.txt formats
- Keep `SKILL.md` under 500 lines
- Keep the `description` frontmatter field front-loaded with keywords

## Testing

To test locally after editing:
```bash
cp -r skills/rank ~/.claude/skills/
```
Then in Claude Code: `/rank https://example.com`

Claude Code picks up changes live — no restart needed after editing `SKILL.md`.

## Updating the install script

The `install.sh` has a hardcoded `REPO` variable. Update it to your actual GitHub username/repo before publishing.

## Common issues

**Skill not appearing in autocomplete** — Claude Code may need a few seconds after installation. If it still doesn't appear, check `~/.claude/skills/rank/SKILL.md` exists.

**Permission prompts for curl/grep** — The `allowed-tools` frontmatter in `SKILL.md` pre-approves these. If you see prompts, verify the frontmatter is present.

**Description cut off** — The combined `description` + `when_to_use` is capped at 1,536 chars. Keep both fields concise.
