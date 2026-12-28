#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH="$PWD:${LEAN_PATH:?Run inside the pinned Mathlib environment}"
export LEAN_NUM_THREADS=1
sha256sum --quiet -c sources.sha256
for m in BaseCut Orderly PrefixTree Capacity Early; do
  lean -DautoImplicit=false -o "$m.olean" "$m.lean"
  leanchecker -v "$m"
done
lean QuickCases.lean > quick.log
python3 cross.py
python3 verify.py
