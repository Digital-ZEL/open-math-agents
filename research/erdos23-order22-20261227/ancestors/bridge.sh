#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../parents:$PWD/../aligned:$PWD/../eleven:${LEAN_PATH:?Build Dispatch79 and its dependency chain first}" LEAN_NUM_THREADS=1
for m in Eligible Paired64 Index64 Cut64 Finish64;do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean --run Controls64.lean
python3 moves.py
bash walk.sh >runs.actual
cmp runs.out runs.actual
bash use.sh
