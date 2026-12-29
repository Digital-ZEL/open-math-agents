#!/usr/bin/env bash
# Run from the directory containing this file. Set GENG if the program is named geng.
set -euo pipefail
GENG=${GENG:-nauty-geng}
CXX=${CXX:-g++}
work=$(mktemp -d "${TMPDIR:-/tmp}/sparse22.XXXXXXXX")
echo "Replay directory $work"
flags=(-O3 -std=c++17 -Wall -Wextra -Werror)
"$CXX" "${flags[@]}" six.cpp -o "$work/six"
for d in 7 8; do
    "$CXX" "${flags[@]}" -DPIVOT="$d" pivot.cpp -o "$work/pivot$d"
done
"$CXX" "${flags[@]}" small.cpp -o "$work/small"
python3 -B ranges.py > "$work/ranges.txt"
while read -r n d t lo hi; do
    base="$work/small-$n-$d"
    "$GENG" -tD$((d-1)) "$t" "$lo:$hi" 2>"$base.log" |
        "$work/small" "$n" "$d" "$base.rows" > "$base.txt"
done < "$work/ranges.txt"
cat "$work"/small-*.txt > "$work/small.txt"
cmp "$work/small.txt" small.txt
for k in 2 3 4 5 6 7 8; do
    n=$((15-k))
    if [[ $k == 8 ]]; then n=8; fi
    "$GENG" -tD5 "$n" 2>"$work/six-$k.log" | "$work/six" "$k" > "$work/six-$k.txt"
done
"$GENG" -tD6 13 19:28 2>"$work/eight.log" | "$work/pivot8" "$work/eight.rows" > "$work/eight.txt"
pids=()
for j in 0 1 2 3; do
    ("$GENG" -tD6 14 23:32 "$j/4" 2>"$work/seven-$j.log" |
        "$work/pivot7" "$work/seven-$j.rows" > "$work/seven-$j.txt") &
    pids+=("$!")
done
for pid in "${pids[@]}"; do wait "$pid"; done
cat "$work"/six-*.txt "$work"/seven-*.txt "$work/eight.txt" > "$work/results.txt"
python3 -B audit.py "$work" | tee "$work/audit.txt"
cmp "$work/results.txt" results.txt
cmp "$work/audit.txt" audit.txt
echo "Counts and witness checks matched"
