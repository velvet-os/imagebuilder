# Instructions for AI agents

Applies to Codex, Claude Code, Copilot and other coding agents working on the downstream Magneton branches.

## Project and navigation

This is a downstream fork of [Velvet OS](https://github.com/velvet-os/imagebuilder), targeting native Debian 13 ARM64 on Lenovo IdeaPad Slim 3 Chromebook 14M868 (Magneton, MT8186/Corsola), using the original Depthcharge firmware. Confirm the actual board before assuming device-specific properties. Preserve other upstream targets.

Read only the documentation relevant to the task, plus these rules:

- [Upstream README](readme.md) and [Corsola README](systems/chromebook_corsola/readme.md): existing support and known limitations.
- [Roadmap](ROADMAP.md): priorities and acceptance criteria.
- [Hardware matrix](HARDWARE.md): diagnostics and physical test evidence.
- [Installation planning](docs/MAGNETON-INSTALL.md): recovery, boot and internal storage prerequisites.
- `scripts/`: shared imagebuilder stages; `systems/chromebook_corsola/`: board-family configuration. Inspect the argument validation, callers and actual source before proposing commands.
- [Upstream documentation](https://velvet-os.github.io/) and relevant upstream kernel/Mesa/Debian sources.

## Scope and implementation

- Inspect the implementation, tests, current diff and worktree before editing. Check relevant open upstream and downstream issues/PRs for existing fixes or duplicate work; disclose if this check was unavailable.
- Make the requested change and its necessary tests/docs. Report unrelated defects separately; no opportunistic rewrites, renames, mass formatting or dependency upgrades.
- Search for existing helpers and fixes first. Keep one authoritative implementation of each operation, configuration policy and validation rule. Extend existing platform hooks rather than duplicating the shared build pipeline.
- Prefer Debian packages, upstream kernel/Mesa support and narrow board-specific overrides to custom patches. Preserve upstream support for other boards. Pin source revisions and record provenance and checksums where available; verify licence compatibility and retain notices.
- Fix root causes rather than hiding errors with retries, ignored exit statuses, arbitrary sleeps or unsupported fallbacks. Preserve useful diagnostics and do not invent hardware identifiers, build options or feature support.
- Keep one logical change per PR. Around 400 changed lines (excluding generated output and fixtures) is a review signal, not a hard limit. Explain larger reviewable stages first: preparation, implementation and tests, then activation. Keep intermediate commits coherent.
- Follow existing shell style; quote expansions and check error handling and cleanup where touched. Avoid repository-wide formatting or lint suppression. Change the source or generator rather than hand-editing generated output.

## Build and verification

Choose checks according to the actual risk; higher tiers include applicable lower tiers. These are local development rules, not a claim that automated coverage exists.

| Tier | Scope | Required evidence |
| --- | --- | --- |
| 0 | Documentation only | Review the full diff, check referenced paths/commands, run applicable documentation checks. |
| 1 | Shell scripts, configuration and non-privileged logic | Syntax checks, focused regression tests and relevant lint where available. Exercise failure paths, missing dependencies and invalid inputs without touching real devices. |
| 2 | Build pipeline, packages, image layout, kernel packaging or installer logic | Build/test in an isolated disposable Debian VM; inspect image layout and kernel/root metadata; verify checksums and manifest. Exercise installer logic on throwaway virtual disks only. Compare against a known-good baseline. |
| 3 | Boot, GPU, video, audio, suspend, power, firmware, installation or kernel updates | Appropriate Tier 2 checks plus real Magneton hardware evidence, including rollback/recovery where applicable. Hardware operations require the permissions below. |

The initial CI performs static checks only. The local equivalent of its shell syntax step, from the repository root, is:

```bash
set -e
while IFS= read -r -d '' script; do
    bash -n "$script"
done < <(find scripts systems/chromebook_corsola -type f -name '*.sh' -print0)
```

See `.github/workflows/magneton-checks.yml` for the actual CI gate. There is no established automated full-image build or hardware-test gate yet; do not invent commands or claim missing coverage exists.

- A bug fix needs a regression test that fails before the fix where feasible; new logic needs a test. If a hardware-dependent failure cannot be reproduced, document that limitation and the exact physical test needed.
- Never weaken assertions, disable a test, suppress a real failure, fabricate logs or count a skipped test as a pass. Distinguish passed, failed, skipped, blocked and not run.
- Run the appropriate tests before claiming success. Record exact commit/source identity, environment, commands, actual counts where available, image SHA256, kernel/Mesa versions and observed results. For behaviour changes compare the baseline and candidate under equivalent conditions.
- A successful shell parse is not an image build; an image build is not a boot; an emulated boot is not physical hardware validation. Report the highest tier actually verified.
- Review the entire diff, including tests and docs. When reviewing a PR, test against the current base in an isolated clean checkout/worktree rather than a stale or dirty tree.

## Device and build safety (non-negotiable)

- Preserve Depthcharge verified-boot-compatible kernel packaging, DTBs, GPT kernel priorities, root identification and a known-good boot path. Do not assume GRUB or generic UEFI. Review kernel update compatibility and provide rollback.
- Inspect scripts and callers before running them. Existing build scripts use fixed paths and /dev/loop0. Use a disposable build VM with no physical disks exposed; verify the loop device is unused and check cleanup before execution. Never run privileged image-building scripts against a normal development host.
- Never execute firmware writes, developer-mode changes, partitioning, formatting, dd, internal installation or other destructive host/device operations on real hardware without explicit approval for that exact operation and a verified target. Read-only diagnostics are distinct from writes. Verify board, root device, recovery and backups before proposing destructive steps.
- Keep audio disabled by default until the upstream warning about abnormal speaker noises has been resolved and safe physical tests confirm the fix. Do not bypass speaker protection or thermal limits.
- Do not silently enable experimental Vulkan, unstable kernels or power-management tweaks. Measure before and after each change.
- Never commit credentials, private logs, firmware dumps, recovery images or generated disk images. Redact serial numbers and other personal identifiers.

## Documentation and handoff

- User-visible changes must update the affected user documentation. Keep roadmap acceptance criteria current; record completed work and remove superseded TODOs without losing durable evidence.
- Put physical test outcomes and unresolved hardware questions in HARDWARE.md (or link to a dedicated test record). Record build/recovery discoveries in the relevant documentation instead of duplicating contracts or maintaining competing guides.
- Distinguish upstream-reported support from locally verified results. When evidence is incomplete, record what is missing and how to obtain it. Do not declare the image ready for installation until the required checks pass.

## Git, review and AI disclosure

- `main` tracks upstream; `magneton` holds reviewed downstream changes; `magneton-testing` is for experiments. Do not edit main or merge/publish/submit upstream without the owner's instruction.
- Preserve existing user changes. Do not commit, push, open/merge PRs, publish releases or post comments/issues except within explicit user authorisation for the task.
- Keep commits logical and describe the reason and root cause. Use concise area-prefixed subjects consistent with the project. Every commit should remain coherent.
- PR descriptions should contain: what and why, changes, **Tested** (source identity, environment, commands and actual results), **Not tested** (including blocked/skipped checks), **AI use** (tool, exact model if known, role), and a readiness verdict. Link related issues. Disclose AI assistance in contributions; follow upstream's actual contribution policy. Do not send untested patches or automated issue/PR spam.
- Do not guess a model name or invent test output. If a test or review is requested, report the findings and verdict; do not post them unless authorised.

## Definition of done

A scoped change is reviewed for compatibility and safety, the applicable verification tier has passed, documentation reflects actual behaviour and rollback is available where needed. Missing required checks mean verification is incomplete: explain the blocker and what remains. Only real hardware evidence establishes physical functionality.

Engineering workflow principles adapted from [XCL agent instructions](https://github.com/xcl-dev/xcl/blob/main/AGENTS.md) and the existing downstream RAMpire/ShellMate rules; project-specific constraints take precedence.
