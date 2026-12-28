#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 generate.py ../aligned/children.out ../eleven/locations.out
cmp masks.out masks.actual
python3 buildtable.py
python3 audit.py proposals.out > margins.actual
cmp margins.out margins.actual
python3 audit.py rejected.out diagnostic > negative.actual
cmp counterexamples.out negative.actual
python3 verify.py
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../aligned" LEAN_NUM_THREADS=1
bash groups.sh
lean -DautoImplicit=false -o Census79.olean Census79.lean
leanchecker -v Census79
