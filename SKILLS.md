# Agent skills

This repository defines two reusable skills for adding hardware projects:

- **board** — add a board and its shared PlatformIO configuration.
- **sketch** — add a sketch beneath an existing board.

The canonical skill documents live in `.agents/skills/`. Matching copies are
provided in each tool's native discovery directory so the same skills can be
loaded by GitHub Copilot, Claude Code, and OpenCode:

| Tool | Skill directory |
| --- | --- |
| GitHub Copilot | `.github/skills/` |
| Claude Code | `.claude/skills/` |
| OpenCode | `.opencode/skills/` |

Keep all copies of a skill in sync when changing its instructions. Start with
[`AGENT.md`](AGENT.md) for repository-wide guidance and [`DESIGN.md`](DESIGN.md)
for the project structure.
