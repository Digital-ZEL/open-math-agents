#!/usr/bin/env bash
# Standalone checks. The optional "full" argument runs both complete searches.
set -euo pipefail
cd "$(dirname "$0")"
mode=${1:-quick}
if [[ "$mode" != quick && "$mode" != full ]]; then
  echo 'Usage: bash run.sh [quick|full]' >&2
  exit 1
fi
work=$(mktemp -d)
echo "Test outputs in $work"
python3 checks.py
python3 routes.py
lean -o "$work/HubFold.olean" HubFold.lean
for src in fragments audit closure; do
  g++ -std=c++17 -O3 -Wall -Wextra "$src.cpp" -o "$work/$src"
done
"$work/closure"
if [[ "$mode" == quick ]]; then
  "$work/fragments" 14
  "$work/audit" 14
  echo 'Quick smoke tests only. Use full to test the 23-vertex claim.'
  exit 0
fi
"$work/fragments" 23 >"$work/fragments.log" &
first=$!
"$work/audit" 23 >"$work/audit.log" &
second=$!
wait "$first"
wait "$second"
cat "$work/fragments.log" "$work/audit.log"
grep -qx 'no candidates at cap 23 rank 0 nodes 313040821' "$work/fragments.log"
grep -qx 'audit cap 23 no candidates, calls 119261508' "$work/audit.log"
echo 'Both searches reproduced.'
