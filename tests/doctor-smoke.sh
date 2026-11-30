#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
doctor=tools/magneton-doctor.sh
bash "$doctor" --help | grep -q '^Usage:'
if bash "$doctor" --invalid >/dev/null 2>&1; then
    echo 'Invalid argument unexpectedly succeeded' >&2
    exit 1
else
    status=$?
    [[ "$status" == 2 ]]
fi
report=$(bash "$doctor")
grep -Fxq 'report_version=1' <<<"$report"
grep -Eq '^architecture=.+$' <<<"$report"
grep -Eq '^board=(magneton|mt8186-unconfirmed|unknown)$' <<<"$report"
grep -Eq '^drm_render_node_count=[0-9]+$' <<<"$report"
grep -Fxq 'physical_graphics_test=not-run' <<<"$report"
grep -Fxq 'physical_boot_test=not-run' <<<"$report"
# No raw logs, addresses, identifiers or unexpected fields in a report.
if grep -Ev '^(report_version|architecture|kernel|board|memory_kib|module_(panfrost|panthor|mt7921e|snd_sof)|drm_render_node_count|storage_mmcblk[0-9]+_(sectors|removable)|physical_(graphics|boot)_test)=[A-Za-z0-9._+~-]+$' <<<"$report"; then
    echo 'Unexpected report output' >&2
    exit 1
fi
printf 'PASS: help, invalid argument, report schema and explicit untested status.\n'
