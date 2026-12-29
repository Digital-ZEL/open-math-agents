#!/usr/bin/env bash
set -euo pipefail
GENG=${GENG:-nauty-geng}
CXX=${CXX:-g++}
work=$(mktemp -d "${TMPDIR:-/tmp}/cut24.XXXXXXXX")
echo "Replay directory $work"
if [[ -n "${MINBIP_TAR:-}" ]]; then
    archive=$MINBIP_TAR
else
    archive="$work/minbip.tar"
    curl -fsSL --retry 2 https://users.cecs.anu.edu.au/~bdm/data/minbip.tar -o "$archive"
fi
for src in profiles columns; do
    "$CXX" -O3 -std=c++17 -Wall -Wextra -Werror "$src.cpp" -o "$work/$src"
done
"$GENG" -tD4 10 4 > "$work/10.g6"
for n in 13 14 15; do
    case "$n" in
        13) range=15 ;;
        14) range=18:20 ;;
        15) range=21:22 ;;
    esac
    "$GENG" -tD3 "$n" "$range" | "$work/profiles" "$n" > "$work/$n.out" 2>> "$work/results.txt"
done
test ! -s "$work/15.out"
"$work/columns" "$work/10.g6" < "$work/14.out" > "$work/terminal.txt" 2>> "$work/results.txt"
cmp "$work/results.txt" results.txt
cmp "$work/terminal.txt" terminal.txt
python3 -B audit.py "$archive" "$work/terminal.txt" "$work/13.out" | tee "$work/audit.txt"
cmp "$work/audit.txt" audit.txt
python3 -B -m unittest test_cut_profile test_half_ranges
echo "Counts, terminal records, catalogue and regression tests matched"
