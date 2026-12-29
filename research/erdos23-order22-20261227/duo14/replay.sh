#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 -B verify.py
python3 -B test_erdos23_budget.py
python3 -B audit.py
export LEAN_PATH="$PWD:${LEAN_PATH:?Build the earlier packages first}"
for m in Duo DuoSeven DuoWalk Duo22; do
  lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
  leanchecker -v "$m"
done
