#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH="$PWD:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
sha256sum --quiet -c sources.sha256
for m in BaseCut MaxCert BranchCut BranchExact BranchFixed Orderly PrefixTree Capacity RangeTree ProofLeaves ScanLeaves WalkLeaves; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean FilterCases.lean > five.actual
diff -u filtercases.log five.actual
lean BranchControl.lean > control.actual
diff -u control.log control.actual
lean LastRow.lean > lastrow.actual
diff -u lastrow.log lastrow.actual
python3 verify9.py
