set -eu
umask 077
d=$(mktemp -d)
mkdir -p free64/data
if [ "${1:-}" = generate ];then
 g++ -std=c++20 -O3 -march=native -fopenmp free64/audit.cpp -o "$d/find"
 "$d/find" >free64/generate.log
fi
g++ -std=c++20 -O3 -march=native -fopenmp -DVERIFY free64/audit.cpp -o "$d/read"
for kind in omit path; do
 rc=0
 "$d/read" 2 "$kind" >"$d/$kind" 2>&1 || rc=$?
 test "$rc" = 4
done
grep 'unjustified omission' "$d/omit"
grep 'bad path' "$d/path"
"$d/read" >"$d/replay.log"
cmp free64/generate.log "$d/replay.log"
tail -1 "$d/replay.log"
