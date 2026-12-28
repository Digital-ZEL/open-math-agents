#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?include the built ancestors and nine modules and their dependencies}"
for m in Descent Exclude Descent22;do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
for n in 13 14;do python3 make.py "$n";done
lean --run Dead.lean 0 1 > dead.actual
python3 verify.py dead.actual > sorted.actual
cmp sorted.actual dead.out
lean --run Live.lean > live.actual
cmp live.actual live.out
lean --run Plain.lean 0 1 > plain.actual
python3 compare.py plain.actual > comparison.actual
cmp comparison.out comparison.actual
sort -n -k1,1 -k2,2 plain.actual > ordered.actual
cmp plain.out ordered.actual
