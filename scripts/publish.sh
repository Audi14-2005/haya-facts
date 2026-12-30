#!/usr/bin/env bash
# Puts the files online. The list goes last, so that it never names a file that is not there.
set -euo pipefail
upload() { for try in 1 2 3; do gh release upload facts "$@" --clobber && return; sleep $((try * 20)); done; return 1; }
newest=$(ls work/files/pack-*.facts | sort -t- -k2 -V | tail -1)
day=$(basename "$newest" | tr -dc 0-9)
upload "$newest"
[ -f "work/files/change-$day.facts" ] && upload "work/files/change-$day.facts"
upload work/state
upload work/seed.id
upload work/files/index.facts
# Files that no list names any more. If this fails, they only take up room.
gh release view facts --json assets --jq '.assets[].name' | grep '\.facts$' | grep -vxFf work/keep.txt | while read -r old; do gh release delete-asset facts "$old" --yes || true; done || true
# GitHub switches off daily jobs where nothing changes for 60 days, so each day leaves a mark.
printf '{\n  "day": "%s",\n  "pack": %s,\n  "change": %s\n}\n' "$(date -u -d "@$((day * 86400))" +%F)" "$(stat -c %s "$newest")" "$(stat -c %s "work/files/change-$day.facts" 2>/dev/null || echo 0)" > status.json
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add status.json
git diff --cached --quiet || { git commit -m "Facts of $(date -u -d "@$((day * 86400))" +%F)"; git pull --rebase; git push; }
