#!/bin/bash
set -eu
cd "$(dirname "$0")"
d=$(mktemp -d)
g++ -O2 -std=c++20 -fopenmp -fsanitize=undefined -fno-sanitize-recover compare.cpp -o "$d/check"
"$d/check" > "$d/counts"
diff -u counts.txt "$d/counts"
sed '/h.ban\[u\]|=((defer/s/.*/                    (void)u;/' ../seven/wide.cpp > "$d/changed.cpp"
sed 's|../seven/wide.cpp|changed.cpp|' compare.cpp > "$d/control.cpp"
g++ -O2 -std=c++20 -fopenmp "$d/control.cpp" -o "$d/control"
rc=0
"$d/control" >"$d/out" 2>&1 || rc=$?
test "$rc" = 3
grep disagreement "$d/out"
echo PASS
g++ -O2 -std=c++20 -fopenmp -fsanitize=undefined -fno-sanitize-recover paths.cpp -o "$d/paths"
"$d/paths"
