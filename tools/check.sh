#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
for file in AGENTS.md ROADMAP.md HARDWARE.md HANDOFF.md TESTING.md CHANGELOG.md docs/MAGNETON-INSTALL.md systems/chromebook_corsola/arch.txt systems/chromebook_corsola/gpt-partitions.txt systems/chromebook_corsola/partition-mapping.txt; do
    test -s "$file" || { printf 'Missing: %s\n' "$file" >&2; exit 1; }
done
# Use a temporary list so find errors cannot be silently lost in process substitution.
list=$(mktemp)
trap 'rm -f -- "$list"' EXIT
find scripts systems/chromebook_corsola tools tests -type f -name '*.sh' -print0 >"$list"
count=0
while IFS= read -r -d '' script; do
    bash -n "$script"
    count=$((count + 1))
done <"$list"
printf 'Parsed %s shell scripts; required files present.\n' "$count"
