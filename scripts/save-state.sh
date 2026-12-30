#!/usr/bin/env bash
# The next run goes on with what this one has already collected.
set -euo pipefail
if [ -s work/state ] && gzip -t work/state; then gh release upload facts work/state --clobber && gh release upload facts work/seed.id --clobber; fi
