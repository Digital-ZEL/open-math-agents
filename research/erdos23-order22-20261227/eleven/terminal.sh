#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
sha256sum --quiet -c sources.sha256
mkdir -p finals
g++ -O3 -Wall -Wextra -std=c++17 Terminal.cpp -o terminal
split -n r/6 -d kept12-13.actual finals/input
pids=()
for f in finals/input??; do
 (./terminal < "$f" | nauty-labelg -qg | sort -S 128M -T finals > "$f.sorted") & pids+=($!)
done
nauty-geng -qtD7 13 18:27 | nauty-labelg -qg | sort -S 256M -T finals > finals/nauty.sorted
for p in "${pids[@]}";do wait "$p";done
sort -m finals/input??.sorted > finals/tree.sorted
cmp finals/{tree,nauty}.sorted
test "$(wc -l < finals/tree.sorted)" = 18838128
echo 'bcc3603469306770d8d376a86569f0caa9f73ed836e5e4e83f1739296b76b719  finals/tree.sorted' | sha256sum -c -
echo '46a35443bfbd3a722dd0549e9f74e6c56ae407a859cd55b43b52a1c55ff25cdf  ../base13/Bare87.lean' | sha256sum -c -
python3 locate.py ../base13/Bare87.lean > locations.actual
cmp locations.out locations.actual
