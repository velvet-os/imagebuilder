# Magneton roadmap

Goal: native, maintainable Debian 13 ARM64 on the Lenovo Magneton Chromebook's internal eMMC, retaining Depthcharge, hardware-accelerated graphics and reliable updates. Prefer upstream fixes and Debian packages.

Development work may proceed on magneton-testing before hardware is available. Do not skip physical gates or treat proposed features as completed.

| Phase | Priority | Work and exit gate |
| --- | --- | --- |
| 0 — Engineering foundation | P0 | Repository rules, local test gate, CI, handoff and read-only inventory. Exit: safe gate passes on exact commit. |
| 1 — Build audit | P0 | Trace existing script inputs, dependencies, caches, loop devices, mounts, cleanup, errors and download integrity. Exit: documented safe native ARM64 VM procedure; regression cases identified. |
| 2 — Baseline image | P0 | Build upstream-compatible Corsola aarch64 trixie image; record source revisions, package manifest, hashes and build logs. Exit: validated GPT, kernel, DTBs and filesystems; no physical disks exposed. |
| 3 — Removable-media validation | P0 | Verify model, recovery media, developer boot settings; boot known-good upstream image and candidate from removable media. Exit: physical hardware report and baseline comparison; no internal wipe. |
| 4 — Internal install and recovery | P1 | Audit installer target validation, persistent boot configuration, eMMC selection and rollback. Exit: isolated virtual-disk tests then explicitly approved physical install, cold boots and tested recovery. |
| 5 — Kernel lifecycle | P1 | Investigate existing two kernel slots, update packaging, success markers and failed-boot fallback. Exit: known-good recovery path and actual update/rollback test. |
| 6 — Graphics and desktop | P1 | Confirm Panfrost, Wayland and GNOME vs upstream desktop; verify Vulkan and hardware video separately. Exit: non-software renderer and measured usability; stable fallback. |
| 7 — Hardware quality | P2 | Wi-Fi, Bluetooth, camera, USB-C, suspend, thermal/battery measurements; research speaker noise without enabling audio by default. Exit: observed results and known limitations. |
| 8 — Repeatable releases | P2 | Isolated ARM64 build automation, reproducibility assessment, manifests, checksums and release notes; no publishing without authorisation. Exit: repeatable verified candidate and clear test status. |
| 9 — Upstream contributions | P3 | Submit small independent fixes only after maintainer policy review and user approval, with evidence and AI disclosure. |

## Current state
Foundation tools are present on the development branch; CI result for the new gate must be checked. All image and hardware phases are pending. Consult HANDOFF.md for verified source observations and TESTING.md for gates.

## First Codex task
Audit build stages on magneton-testing. Produce a dependency and side-effect map, check upstream open issues, identify unsafe assumptions and propose small reviewable fixes with regression tests. Do not run privileged scripts yet. Update HANDOFF.md and this roadmap with actual findings.

## Maintenance
Keep roadmap items actionable with a measurable exit gate. Record evidence in HANDOFF.md or HARDWARE.md and remove superseded tasks. Avoid calendar estimates until build and physical test constraints are known.
