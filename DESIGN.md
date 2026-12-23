# Project design

## Purpose

This repository keeps PlatformIO firmware projects organized by hardware
target. A board contains shared configuration and zero or more independent
sketches; each sketch is a buildable firmware project.

## Directory layout

```text
platformio.ini
boards/
  <board-name>/
    platformio.ini
    sketches/
      <sketch-name>/
        platformio.ini
        include/
        src/
```

The root `platformio.ini` defines repository-wide PlatformIO settings. A
board-level configuration defines the platform, framework, board identifier,
and any defaults shared by that board's sketches. A sketch-level configuration
defines its environment and includes the shared root and board configurations
with relative paths.

## Configuration and source conventions

- Use lowercase kebab-case for board and sketch directory names.
- Use a distinct PlatformIO environment name per sketch, normally matching the
  sketch directory name.
- Keep hardware-specific shared settings at the board level and firmware
  implementation details inside the sketch.
- Follow the existing sketch configuration pattern when creating projects;
  do not change source-directory or inheritance behavior repository-wide as
  part of adding an unrelated board or sketch.
- Keep code under the sketch's `src/` and headers under `include/`, following
  the existing project layout.

## Adding projects

The `board` and `sketch` skills define the step-by-step procedures. After
adding or changing a sketch, install its dependencies and build its named
environment with PlatformIO. Uploading is a separate, hardware-dependent
operation and should only be done when requested.
