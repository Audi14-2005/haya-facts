#!/usr/bin/env bash
# One open issue while the daily job fails. GitHub sends the owner a mail about it.
set -euo pipefail
title="The daily facts are not up to date"
run="$GITHUB_SERVER_URL/$GITHUB_REPOSITORY/actions/runs/$GITHUB_RUN_ID"
open=$(gh issue list --state open --search "\"$title\" in:title" --json number --jq '.[0].number // empty')
if [ "$1" = failed ]; then
  text="This run failed: $run. Phones keep the facts they have. The next run tries again by itself."
  if [ -n "$open" ]; then gh issue comment "$open" --body "$text"; else gh issue create --title "$title" --body "$text"; fi
elif [ -n "$open" ]; then
  gh issue close "$open" --comment "It works again: $run"
fi
