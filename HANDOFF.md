# Engineering handoff

Durable findings, not a session transcript. Update when evidence changes; link test records and source commits rather than duplicating contracts.

## Baseline
- Fork upstream main is preserved. Work starts on magneton-testing; reviewed changes move to magneton.
- Upstream target: chromebook_corsola / aarch64 / trixie. Argument validation requires an architecture-compatible host. Native ARM64 disposable Debian VM preferred.
- Upstream build uses fixed /compile/local paths, bind mounts, chroot and /dev/loop0. Audit cleanup, target checking and error propagation before running.
- Corsola partition mapping: ext4 boot (3), Btrfs root (4); create-image.sh creates two ChromeOS kernel slots before those partitions. This is not proof of working A/B updates.
- Corsola get-files.sh references kernel 6.18.34-stb-cbm+ at the inspected baseline. Verify release availability, integrity and dependencies.
- Upstream Corsola README explicitly disables sound after reports of abnormal noises. Do not enable speakers automatically.
- Prior downstream static CI passed; no physical test, custom image, installation or kernel update is verified.

## Next work
1. Run the new safe test gate; fix any actual failures.
2. Trace the upstream build and its dependencies, including cache reuse, source pinning and cleanup. Audit upstream fixes and duplicate work.
3. Produce an isolated baseline build and image inspection tooling; capture provenance and package manifest.
4. Boot upstream removable media on the actual device and collect a reviewed hardware report; only then customise and test.

## Open questions
Exact firmware write protection and persistence procedure, eMMC identity, baseline Mesa renderer, video decoding, suspend, audio safety, and the installer version/rollback contract remain unverified. Record answers in the relevant docs or hardware matrix, not as assumptions.
