#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -f "$d"/{filters,girth,audit,trace,SharpSix.olean,TriangleEight.olean}; rmdir "$d"' EXIT
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-6}
for f in filters girth audit; do
    g++ -std=c++17 -O3 -Wall -Wextra -fopenmp "$f.cpp" -o "$d/$f"
done
"$d/filters"
for f in girth audit; do
    for pair in 3:1 4:2 5:9 6:18 7:19 8:24; do
        w=${pair%:*}
        "$d/$f" "$w" >"$d/trace"
        test "$(tail -1 "$d/trace")" = exhausted
        test "$(tail -2 "$d/trace"|head -1|cut -d' ' -f1)" = "${pair#*:}"
        echo "$f width $w last layer $(tail -2 "$d/trace"|head -1|cut -d' ' -f1-2)"
    done
done
python3 checks.py
for f in SharpSix TriangleEight;do lean -o "$d/$f.olean" "$f.lean";done
echo 'All checks passed.'
