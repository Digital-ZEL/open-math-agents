set -eu
d=$(mktemp -d)
g++ -O3 -march=native -std=c++20 raw64/forced.cpp -o "$d/check"
rc=0
"$d/check" bad >"$d/out" 2>&1 || rc=$?
test "$rc" = 4
grep 'missing empty forced subset' "$d/out"
"$d/check" >raw64/forced-counts.txt
tail -1 raw64/forced-counts.txt
