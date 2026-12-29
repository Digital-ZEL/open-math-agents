#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d "${TMPDIR:-/tmp}/cut-seven.XXXXXXXX")
echo "Replay directory $work"
geng=${GENG:-nauty-geng}
if [[ -n "${MINBIP_TAR:-}" ]]; then
    archive=$MINBIP_TAR
else
    archive="$work/minbip.tar"
    curl -fsSL --retry 2 https://users.cecs.anu.edu.au/~bdm/data/minbip.tar -o "$archive"
fi
"${CXX:-g++}" -std=c++17 -Wall -Wextra -Werror -O3 columns.cpp -o "$work/columns"
"$geng" -tD3 11 6 > "$work/small.g6"
"$geng" -tD3 15 20 > "$work/large.g6"
python3 -B replay.py "$work" | tee "$work/results.txt"
python3 -B audit.py "$archive" "$work/terminal.txt" | tee -a "$work/results.txt"
python3 -B weights.py | tee -a "$work/results.txt"
python3 -B check_weights.py "$geng" | tee -a "$work/results.txt"
diff -u results.txt "$work/results.txt"
python3 -B -m unittest discover -v
echo "All counts, witnesses, residual bounds and tests matched."
