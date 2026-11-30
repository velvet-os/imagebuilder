#!/usr/bin/env bash
# Passive baseline only. No package installation, root access, network or device writes.
set -euo pipefail
case "${1-}" in
    --help|-h) printf '%s\n' 'Usage: bash tools/magneton-doctor.sh' 'Read-only hardware summary. Review before sharing.'; exit 0 ;;
    '') ;;
    *) printf '%s\n' 'Unknown argument; use --help.' >&2; exit 2 ;;
esac
if (( $# > 0 )); then exit 2; fi
printf 'report_version=1\narchitecture=%s\nkernel=%s\n' "$(uname -m)" "$(uname -r)"
board=unknown
if [[ -r /proc/device-tree/compatible ]]; then
    if tr '\000' '\n' </proc/device-tree/compatible | grep -Fxq 'google,magneton'; then
        board=magneton
    elif tr '\000' '\n' </proc/device-tree/compatible | grep -Fxq 'mediatek,mt8186'; then
        board=mt8186-unconfirmed
    fi
fi
printf 'board=%s\n' "$board"
awk '/^MemTotal:/ {print "memory_kib=" $2}' /proc/meminfo
for module in panfrost panthor mt7921e snd_sof; do
    state=not-observed
    if [[ -d /sys/module/$module ]]; then state=present; fi
    printf 'module_%s=%s\n' "$module" "$state"
done
shopt -s nullglob
nodes=(/dev/dri/renderD*)
printf 'drm_render_node_count=%s\n' "${#nodes[@]}"
for dev in /sys/block/mmcblk[0-9]*; do
    [[ -r "$dev/size" && -r "$dev/removable" ]] || continue
    name=${dev##*/}
    [[ "$name" =~ ^mmcblk[0-9]+$ ]] || continue
    printf 'storage_%s_sectors=%s\nstorage_%s_removable=%s\n' "$name" "$(cat "$dev/size")" "$name" "$(cat "$dev/removable")"
done
printf 'physical_graphics_test=not-run\n'
printf 'physical_boot_test=not-run\n'
