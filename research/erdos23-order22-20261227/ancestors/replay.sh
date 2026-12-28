#!/usr/bin/env bash
set -euo pipefail
bash prepare.sh
export LEAN_PATH="$PWD:$PWD/../parents:$PWD/../aligned" LEAN_NUM_THREADS=1
for m in Compact64 Bounds64; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
bash build.sh
bash ranges.sh .
