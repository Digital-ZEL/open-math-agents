#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -f "$d"/{profile,inspect,trace,keys,Catalog.olean,Lift.olean};rmdir "$d"' EXIT
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-8}
for f in profile inspect; do
    g++ -std=c++17 -O3 -Wall -Wextra -fopenmp "$f.cpp" -o "$d/$f"
done
"$d/inspect" 6 >"$d/keys"
# Keys within each layer may be printed in any order.
diff <(LC_ALL=C sort keys) <(LC_ALL=C sort "$d/keys")
python3 -B check.py
lean -o "$d/Catalog.olean" Catalog.lean
lean -o "$d/Lift.olean" Lift.lean
"$d/profile" 6 >"$d/trace"
cmp "$d/trace" profile.log
test "$(tail -1 profile.log)" = exhausted
echo 'All checks passed.'
