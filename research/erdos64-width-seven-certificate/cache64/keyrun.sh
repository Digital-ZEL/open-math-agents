set -eu
cd "$(dirname "$0")"
base=$PWD
d=$(mktemp -d)
python3 keycheck.py
python3 sorted.py > "$d/a.cpp"
g++ -O3 -march=native -fopenmp -std=c++20 "$d/a.cpp" -o "$d/a"
echo "$d"
(cd "$d"; ./a 7 sorted > "$base/sorted.log" 2>"$base/checks.txt")
cut -d' ' -f1,2 sorted.log | diff -u ../seven/seven.txt -
cmp "$d/digests" ../seven/digests
cp "$d/digests" audited-digests
echo PASS
