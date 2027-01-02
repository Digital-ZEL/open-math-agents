set -eu
ulimit -c 0
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 keycheck.py
python3 sorted.py bad > "$d/bad.cpp"
g++ -O2 -std=c++20 -fopenmp "$d/bad.cpp" -o "$d/bad"
rc=0
"$d/bad" 7 >"$d/bad.log" 2>&1 || rc=$?
test "$rc" = 6
grep 'unjustified rejection' "$d/bad.log" | head -1
python3 preserve.py bad > "$d/control.cpp"
g++ -O2 -std=c++20 -fopenmp "$d/control.cpp" -o "$d/control"
rc=0
"$d/control" 7 >"$d/control.log" 2>&1 || rc=$?
test "$rc" = 134
grep 'status(u)==decoded.status(i)' "$d/control.log"|head -1

python3 compare.py bad > "$d/omit.cpp"
g++ -O2 -std=c++20 -fopenmp "$d/omit.cpp" -o "$d/omit"
rc=0
"$d/omit" 7 >"$d/omit.log" 2>&1 || rc=$?
test "$rc" = 8
grep 'missing child' "$d/omit.log"
echo PASS
