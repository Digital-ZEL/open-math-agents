#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH="$PWD:$PWD/../trim:$PWD/../star:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
python3 next.py
python3 stop10.py
for m in EmptyStep Stops; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean Probe10.lean > probe.actual
diff -u probe.out probe.actual
