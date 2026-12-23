---
name: sketch
description: Add an independently buildable PlatformIO firmware sketch under an existing board while following this repository's structure.
---

# Adding a sketch

Use this skill to add firmware to an existing board.

1. Choose a descriptive lowercase kebab-case name and create
   `boards/<board-name>/sketches/<sketch-name>/`.
2. Add a sketch-local `platformio.ini`. Give its environment the sketch name
   and inherit the root and parent board configurations using relative
   `extra_configs` paths. Check the paths from the sketch directory rather
   than copying paths blindly.
3. Keep implementation files in `src/` and headers in `include/`. Keep
   libraries and tests local to the sketch when needed. Do not reference
   source files from sibling sketches.
4. Use the existing sketch's PlatformIO configuration and source-directory
   behavior as the template. Preserve the shared include, library, and test
   conventions; do not change repository-wide settings for a sketch-specific
   need.
5. Install dependencies and build the exact named environment, for example:

   ```bash
   pio pkg install -d "$PROJECT" -e <sketch-name>
   pio run -d "$PROJECT" -e <sketch-name>
   ```

6. Upload only when requested and a compatible board is connected.

Keep each sketch an independent PlatformIO project so it can be built without
changing the working directory or configuration of another sketch.
