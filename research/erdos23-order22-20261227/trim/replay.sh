#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../star:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate the pinned Mathlib}"
export LEAN_NUM_THREADS=1
for m in Blank Trim TrimSplit; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean Dead.lean > dead.actual
diff -u dead.out dead.actual
lean TrimTrials.lean > trim.actual
diff -u trim.out trim.actual
python3 audit_trim.py

lean Threshold.lean > threshold.actual
diff -u threshold.out threshold.actual
