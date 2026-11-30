# Magneton development roadmap

Goal: a maintainable, native Debian 13 ARM64 desktop on internal eMMC, with the original Depthcharge firmware, usable graphics and reliable updates. This is a plan, not a claim of completed work.

| Priority | Task | Acceptance criteria |
|---|---|---|
| P0 | Confirm board, recovery and boot prerequisites | Board ID verified; recovery media tested; firmware settings documented for exact revision |
| P0 | Baseline upstream external image | Record image source/checksum and boot on physical Magneton before customisation |
| P0 | Audit build and installer | Trace scripts, fixed paths, loop device usage, partition mapping and installer target checks; demonstrate isolated build and recovery procedure |
| P1 | Reproducible Debian 13 image | Pin dependencies and kernel artefact; record build commands, image checksum, installed package manifest and provenance |
| P1 | Graphics | Validate Panfrost renderer, DRM nodes and actual accelerated desktop; test Wayland and video; record Vulkan availability separately |
| P1 | Internal install and updates | Verify eMMC identity and backup; successful boot and reboot without external media; tested kernel update and rollback |
| P2 | Desktop and usability | Compare upstream desktop with GNOME Wayland, record resource use and battery performance; retain fallback |
| P2 | Power and suspend | Measure idle power, suspend/resume, charging and thermal behaviour; no undocumented tuning |
| P2 | Audio and camera | Investigate upstream audio warning before enabling speakers; test headphones, mic and camera safely |
| P3 | Upstream contributions | Minimal scoped patches, physical test evidence and maintainer policy review |

## Build work
Start with `scripts/prepare.sh`, `scripts/get-files.sh`, `scripts/create-fs.sh`, `scripts/create-image.sh`, and `systems/chromebook_corsola/`. Read argument validation before proposing exact invocations. The current Corsola get-files script references kernel release 6.18.34-stb-cbm+; verify availability and compatibility rather than changing it blindly. Build on a disposable Debian environment, not the Chromebook host or Crostini by default.

Initial CI is syntax-only. An image build workflow is deferred until the privileged build prerequisites, isolation, runner architecture, artefact integrity and resource requirements have been audited.
