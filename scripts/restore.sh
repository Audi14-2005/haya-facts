#!/usr/bin/env bash
# Gets the state, the list and the newest pack of the last run. The first run starts from the seed.
set -euo pipefail
mkdir -p work/files
if ! gh release view facts >/dev/null 2>&1; then
  gh release create facts --title "World facts" --notes "The files that phones load. They are replaced every day."
fi
assets=$(gh release view facts --json assets --jq '.assets[].name')
has() { grep -qx "$1" <<<"$assets"; }
cp seed/state work/state
sha256sum seed/state | cut -c1-64 > work/seed.id
if has state && has seed.id; then
  mkdir -p work/online
  gh release download facts --pattern state --pattern seed.id --dir work/online
  # A new seed in this repository wins over a state that grew from an older one.
  if cmp -s work/seed.id work/online/seed.id; then mv work/online/state work/state; fi
fi
if has index.facts; then
  gh release download facts --pattern index.facts --dir work/files
  newest=$(grep -E '^pack-[0-9]+\.facts$' <<<"$assets" | sort -t- -k2 -n | tail -1)
  gh release download facts --pattern "$newest" --dir work/files
fi
ls -la work work/files
