# Development instructions

## Scope and priorities
This is a downstream fork of [Velvet OS](https://github.com/velvet-os/imagebuilder), targeting Debian 13 ARM64 on Lenovo IdeaPad Slim 3 Chromebook 14M868 (Magneton, MT8186/Corsola). Verify the actual board and hardware before assuming any device-specific property. Preserve upstream support for other boards.

- `main` tracks upstream; `magneton` holds reviewed downstream changes; `magneton-testing` is for experiments. Do not change main or merge/publish/submit upstream without the owner's instruction.
- Read upstream documentation, `systems/chromebook_corsola/readme.md`, `ROADMAP.md`, `HARDWARE.md`, and the relevant scripts before changing anything.
- Prefer Debian packages, upstream kernel/Mesa support and narrow board-specific overrides to custom patches. Do not refactor unrelated systems. Investigate existing fixes and licenses first; pin source revisions and record provenance and checksums where available.
- Inspect scripts and their callers before executing them. Work on small coherent commits; explain why changes are needed. Do not invent device IDs, build options, supported features or hardware test outcomes.
- Preserve Depthcharge verified-boot-compatible kernel packaging, DTBs, GPT kernel priorities, root identification and a known-good boot path. Do not assume GRUB or generic UEFI. Review boot and kernel update compatibility before upgrades; provide rollback.
- Never execute firmware writes, developer-mode changes, partitioning, formatting, dd, internal installation or other destructive host/device operations without explicit approval for that exact operation and verified target. Use an isolated disposable build VM with no physical disks exposed. Existing scripts assume fixed paths and /dev/loop0; confirm the loop device is unused before executing. Do not run privileged scripts in a normal development environment.
- Keep audio disabled by default until the upstream warning about abnormal speaker noises has been resolved and safe hardware tests confirm the fix. Do not bypass speaker protection or thermal limits.
- Do not silently enable experimental Vulkan, unstable kernels or power-management tweaks. Measure before and after each change.
- Run relevant static checks and isolated image tests; record exact commands, versions, logs, result and limitations. A build passing does not prove a boot or hardware feature works. Only the owner or a real hardware tester can verify physical results.
- Maintain documentation for users, preserve GPL notices and attribution, and disclose AI assistance where upstream policy requires or where it materially aids review. Do not send untested patches or automated issue/PR spam upstream.

## Definition of done
A scoped change is reviewed for safety and compatibility, has an appropriate repeatable test, documents results and limitations, and leaves rollback available. Ask for physical test evidence rather than claiming success. Never commit credentials, private logs, firmware dumps or recovery images.
