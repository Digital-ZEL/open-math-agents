#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -f "$d"/{filters,fast,transitions,trace,SharpBound.olean,Exchange.olean}; rmdir "$d"' EXIT
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-12}
for f in filters transitions fast;do
    g++ -std=c++17 -Wall -Wextra -O3 -fopenmp "$f.cpp" -o "$d/$f"
done
"$d/filters"
"$d/transitions"
python3 checks.py
(
lean -o "$d/Exchange.olean" Exchange.lean
lean -o "$d/SharpBound.olean" SharpBound.lean
) &
proof=$!
"$d/fast" 6 | tee "$d/trace"
cut -d' ' -f1-2 "$d/trace" | cmp - layers.txt
wait "$proof"
echo 'All checks passed.'
