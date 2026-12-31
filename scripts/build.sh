#!/usr/bin/env bash
# Builds the files of today. Stops in time, so that the state can still be saved.
set -euo pipefail
if [ -z "${FACTS_KEY:-}" ]; then echo "::error::The secret FACTS_KEY is missing"; exit 1; fi
before=$(sha256sum work/files/index.facts 2>/dev/null || true)
if ! timeout --signal=TERM --kill-after=60s 320m java -Xmx4g -jar build-facts.jar build work 2> >(tee work/errors.txt >&2); then
  sleep 1
  # Shown on the page of the run, so that nobody has to search the log.
  echo "::error::$(grep -m1 -E 'Exception|Error' work/errors.txt || echo 'The time was up or the run was stopped')"
  exit 1
fi
after=$(sha256sum work/files/index.facts)
if [ "$before" = "$after" ]; then new=false; else new=true; fi
echo "new=$new" >> "$GITHUB_OUTPUT"
echo "New files: $new"
