#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
out=$(mktemp -d)
echo "Fresh replay directory $out"
python3 trace.py
python3 alternate.py
python3 moves.py
for name in trace alternate moves;do
 mkdir "$out/$name"
 g++ -O3 -std=c++20 -fopenmp "$name.cpp" -o "$out/$name/scan"
 (cd "$out/$name"; ./scan 7 54 >layers.log)
 cmp "$out/$name/digests" digests
 cut -d' ' -f1,2 "$out/$name/layers.log" >"$out/$name/counts"
 cmp "$out/$name/counts" seven.txt
done
