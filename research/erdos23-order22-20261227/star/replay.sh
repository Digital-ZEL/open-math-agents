#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate the pinned Mathlib}"
export LEAN_NUM_THREADS=1
python3 build7.py
for m in Star StarSplit SevenMoves; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean Trials7.lean > seven.actual
diff -u seven.out seven.actual
lean StarTrials.lean > star.actual
diff -u star.out star.actual
python3 audit7.py
python3 build8.py
lean -DautoImplicit=false -o Hints8.olean Hints8.lean
leanchecker -v Hints8
lean Trials8.lean > eight.actual
diff -u eight.out eight.actual
python3 audit8.py
