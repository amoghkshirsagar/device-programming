# Agent guidance

## Repository structure

- Each hardware target belongs in `boards/<board-name>/`.
- Put board-wide PlatformIO defaults in `boards/<board-name>/platformio.ini`.
- Put each independent firmware project in
  `boards/<board-name>/sketches/<sketch-name>/`.
- A sketch owns its `platformio.ini`, source, headers, and any project-specific
  libraries or tests. Keep board-specific settings out of unrelated sketches.
- The root `platformio.ini` contains shared PlatformIO settings. Sketch
  configurations may include it and the parent board configuration using
  relative `extra_configs` paths.

## Working on the project

- Read [`DESIGN.md`](DESIGN.md) and the relevant `board` or `sketch` skill
  before adding a target.
- Preserve the existing board → sketches hierarchy and use lowercase
  kebab-case directory names.
- Use the exact PlatformIO environment name when installing dependencies,
  building, uploading, or opening the monitor.
- Prefer a targeted PlatformIO build for the changed sketch. Do not upload
  firmware unless explicitly requested.
- Keep each sketch buildable independently; do not make a sketch depend on
  files from a sibling sketch.
- Keep the GitHub Copilot, Claude Code, and OpenCode copies of skill documents
  aligned with the canonical copies under `.agents/skills/`.
