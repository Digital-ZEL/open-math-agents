#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -f "$d"/{profile,extract,ports,audit,trace,keys,raw,second,Closure.olean};rmdir "$d"' EXIT
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-10}
for f in ports audit extract; do
    g++ -std=c++17 -O3 -Wall -Wextra -fopenmp "$f.cpp" -o "$d/$f"
done
if [[ ${1:-} == --full ]];then
    g++ -std=c++17 -O3 -Wall -Wextra -fopenmp profile.cpp -o "$d/profile"
    "$d/profile" 6 >"$d/trace"
    cmp "$d/trace" profile.log
fi
"$d/extract" 6 >"$d/keys"
grep -v '^K ' "$d/keys" | cmp - <(head -31 profile.log)
test "$(grep -c '^K ' "$d/keys")" = 11951
"$d/ports" <"$d/keys" >"$d/raw"
"$d/audit" <"$d/keys" >"$d/second"
cmp "$d/raw" "$d/second"
python3 -B check.py "$d/raw"
lean -o "$d/Closure.olean" Closure.lean
echo 'Archive checks passed.'
