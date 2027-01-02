set -eu
umask 077
cd "$(dirname "$0")"
base=$PWD
d=$(mktemp -d)
mkdir -p commands
python3 instrument.py bad >"$d/bad.cpp"
g++ -fopenmp -std=c++20 -O2 "$d/bad.cpp" -o "$d/bad"
rc=0
(cd ../link64/certificate; "$d/bad" 2 "$d") >control.log 2>&1 || rc=$?
test "$rc" = 7
grep 'descriptor mismatch' control.log
python3 instrument.py >"$d/run.cpp"
g++ -fopenmp -std=c++20 -march=native -O3 "$d/run.cpp" -o "$d/run"
(cd ../link64/certificate; "$d/run" 60 "$base/commands") >full.log
cmp full.log ../link64/read.log
tail -1 full.log
