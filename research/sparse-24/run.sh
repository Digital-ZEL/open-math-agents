#!/usr/bin/env bash
set -euo pipefail
GENG=${GENG:-nauty-geng}
CXX=${CXX:-g++}
work=$(mktemp -d "${TMPDIR:-/tmp}/sparse24.XXXXXXXX")
echo "Replay directory $work"
"$CXX" -O3 -std=c++17 -Wall -Wextra -Werror degree9.cpp -o "$work/nine"
pids=()
for j in 0 1 2 3 4 5; do
    ("$GENG" -tD7 14 21:36 "$j/6" 2>"$work/$j.log" |
         "$work/nine" "$work/$j.rows" > "$work/$j.txt") &
    pids+=("$!")
done
for pid in "${pids[@]}"; do wait "$pid"; done
cat "$work"/[0-5].txt > "$work/results.txt"
cmp "$work/results.txt" results.txt
python3 -B audit.py "$work" | tee "$work/audit.txt"
cmp "$work/audit.txt" audit.txt
echo "Counts and witness checks matched"
