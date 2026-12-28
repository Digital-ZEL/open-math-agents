#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../eleven:${LEAN_PATH:?Build OpenEnd and historical dependencies first}"
for m in Outside87 Saturated; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean --run Controls.lean
python3 sibling.py
sha256sum --quiet -c sources.sha256
lean --run Sibling.lean
