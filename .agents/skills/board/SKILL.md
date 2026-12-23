---
name: board
description: Add a hardware board directory and shared PlatformIO configuration while preserving this repository's board-first layout.
---

# Adding a board

Use this skill when adding a new hardware target to this repository.

1. Choose a descriptive lowercase kebab-case name based on the board or
   supported development kit.
2. Create `boards/<board-name>/platformio.ini`.
3. Define the PlatformIO platform, framework, and exact PlatformIO board ID
   in the board configuration. Put only settings that apply to sketches on
   this board here.
4. Create `boards/<board-name>/sketches/` for firmware projects. Put each
   sketch in its own child directory; do not put firmware source directly in
   the board directory.
5. Add sketches using the `sketch` skill. Their `platformio.ini` files should
   inherit shared root and board configuration via relative
   `extra_configs` paths, following the existing examples.
6. Confirm the selected board ID and platform are valid for PlatformIO, then
   build a sketch's named environment to verify the configuration.

Keep board configuration isolated from other boards. Do not edit the root
configuration to accommodate settings that apply to only one board.
