# maDisplayTools

MATLAB tools for LED arena display systems (G3, G4, G4.1, G6) used in fly behavioral experiments.

## Overview

This repository provides tools for:
- **Pattern Generation** — Create visual stimuli for cylindrical LED arenas
- **Arena Configuration** — Define and manage arena geometries
- **SD Card Deployment** — Prepare patterns for hardware playback
- **TCP Communication** — Control arena displays via network

> ⚠️ **G6 `.pat` format migration (2026-05-24)** — All G6 v2 `.pat` files produced before merge commit `094e961` (PR [#27](https://github.com/reiserlab/maDisplayTools/pull/27)) are obsolete. The new format adds a CRC-8/AUTOSAR header byte and a per-frame CRC-16/CCITT-FALSE trailer (per [panel-protocol spec](https://github.com/reiserlab/Modular-LED-Display/blob/main/docs/development/g6_04-pattern-file-format.md) § Frame Format). Old files fail file-size validation in `maDisplayTools.load_pat`. Regenerate via `PatternGeneratorApp`, `g6_save_pattern`, or webDisplayTools' `tests/generate-roundtrip-patterns.js`. Verify with `node tests/verify-pat-crc.js <pattern-dir>` (from the webDisplayTools repo). G4 / G4.1 files are unaffected.

## Quick Start

```matlab
% Add maDisplayTools to path
run('maDisplayTools.m')

% Launch the Pattern Generator App
PatternGeneratorApp
```

## Pattern Generator

The **PatternGeneratorApp** (`patternGenerator/PatternGeneratorApp.m`) is a modern App Designer GUI for creating visual patterns across all supported display generations.

### Features

- **Multi-generation support** — G3 (8×8), G4/G4.1 (16×16), G6 (20×20) pixel panels
- **Pattern types** — Square grating, sine grating, edge, starfield, off-on
- **Motion types** — Rotation, translation, expansion-contraction
- **Grayscale modes** — Binary (1-bit) and grayscale (4-bit)
- **Arena config integration** — Load YAML configs from `configs/arenas/`
- **Real-time preview** — LED-accurate green phosphor colormap
- **Playback controls** — Animate patterns at 1/5/10/20 FPS
- **Arena info display** — Shows panels, pixels, and degrees per pixel

### Usage

1. Select an arena configuration from the dropdown
2. Choose pattern type, motion type, and parameters
3. Adjust spatial frequency, step size, and grayscale levels
4. Preview the pattern using the frame slider or Play button
5. Generate and save the pattern

## Directory Structure

```
maDisplayTools/
├── configs/
│   ├── arenas/           # Arena YAML configs (G6_2x10, G41_2x12_cw, etc.)
│   └── rigs/             # Rig configs (reference arena YAML + hardware settings)
├── controller/           # PanelsController for TCP communication
├── docs/                 # Documentation and roadmap
├── examples/             # Test patterns and example scripts
├── g6/                   # G6-specific encoding tools
├── patternGenerator/     # Pattern generation tools and GUI
│   ├── PatternGeneratorApp.m    # Main App Designer GUI
│   ├── Pattern_Generator.m      # Core pattern generation engine
│   └── support/                 # Helper functions
├── utils/                # Utility functions
│   ├── design_arena.m           # Arena geometry visualization
│   ├── get_generation_specs.m   # Panel specs (single source of truth)
│   ├── load_arena_config.m      # Load arena YAML configs
│   ├── load_rig_config.m        # Load rig configs
│   └── prepare_sd_card.m        # SD card deployment
└── maDisplayTools.m      # Path setup script
```

## Arena Configurations

Standard arena configs are in `configs/arenas/`:

| Config | Generation | Panels | Description |
|--------|------------|--------|-------------|
| G6_2x10 | G6 | 2×10 | Full G6 arena, 360° coverage, 20 panels |
| G6_2x8of10 | G6 | 2×8 of 10 | Walking arena, columns 0 + 9 uninstalled (288° coverage), 16 panels |
| G6_3x12of18 | G6 | 3×12 of 18 | Partial arena, 12 of 18 columns installed (240° coverage), 36 panels |
| G6_1x12of18 | G6 | 1×12 of 18 | Bench build on the arena_12-18 board, one panel high (240° coverage), 12 panels |
| G6_3x10of14 | G6 | 3×10 of 14 | Partial ring, 10 of 14 columns installed (~257° coverage), 30 panels |
| G6_2x10of14 | G6 | 2×10 of 14 | Partial ring, 10 of 14 columns installed (~257° coverage), 20 panels |
| G6_3x16_full | G6 | 3×16 | Full arena, 360° coverage, 48 panels |
| G41_2x12_cw | G4.1 | 2×12 | Clockwise, c0 at south |
| G4_3x12_full | G4 | 3×12 | 3-row full arena |
| G4_4x12_full | G4 | 4×12 | 4-row full arena |

## Related Repositories

- **[webDisplayTools](https://github.com/reiserlab/webDisplayTools)** — Web-based editors (arena editor, 3D viewer, panel editor)
- **[G4_Display_Tools](https://github.com/reiserlab/G4_Display_Tools)** — Legacy G4 tools (reference)

## Documentation

- [G4G6 Roadmap](docs/G4G6_ROADMAP.md) — Development roadmap and session notes
- [Experiment Pipeline Guide](docs/experiment_pipeline_guide.md) — YAML experiment workflow
- [SD Card Deployment](docs/sd_card_deployment_notes.md) — Pattern deployment guide

## Requirements

- MATLAB R2020b or later (App Designer support)
- [YAML library](https://github.com/serg3y/MatLab-YAML) (included in `external/`)

## Citations

Serge (2025). Read and Write YAML files (https://github.com/serg3y/MatLab-YAML/releases/tag/1.1.2), GitHub. Retrieved December 9, 2025.
