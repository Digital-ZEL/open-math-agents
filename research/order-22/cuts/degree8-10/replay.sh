#!/usr/bin/env bash
# Rebuild the graph lists, match their hashes, reconstruct the cuts,
# then verify each graph and each distribution with integer arithmetic.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dest="$(mktemp -d "${TMPDIR:-/tmp}/degree-check.XXXXXXXX")"
echo "Results and intermediate graph files will remain under $dest"
cd "$dest"
geng="${GENG:-nauty-geng}"
compiler="${CXX:-g++}"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"
"$compiler" -O3 -std=c++17 -fopenmp "$src/search.cpp" -o search
"$compiler" -O3 -std=c++17 -fopenmp "$src/verify.cpp" -o verify
"$geng" -tq 11 18:30 > r11.g6
"$geng" -tq -D9 12 18:36 > r12.g6
"$geng" -tq -D8 13 18:42 > r13.g6
sha256sum -c "$src/SHA256SUMS"
./search 12 0 150 < r12.g6 > rows12.txt 2>search12.log
./search 13 0 90 < r13.g6 > rows13.txt 2>search13.log
for n in 11 12 13; do
  rows="rows$n.txt"
  if [[ "$n" == 11 ]]; then rows=r11.g6; fi
  ./verify "$n" "r$n.g6" "$rows" "$src/extra$n.txt" > "special$n.txt" 2>"audit$n.log"
  tail -1 "audit$n.log"
  grep -q 'unresolved=0 ' "audit$n.log"
done
# A deliberately invalid witness must fail.
head -1 r11.g6 > first.g6
printf '%s 1 0 1\n' "$(cat first.g6)" > invalid.txt
if ./verify 11 first.g6 first.g6 invalid.txt > invalid.out 2> invalid.log; then
  echo 'Corrupted witness incorrectly accepted.' >&2
  exit 1
fi
grep -q 'unresolved=1 ' invalid.log
echo 'Negative control rejected. All three catalogues passed.'
