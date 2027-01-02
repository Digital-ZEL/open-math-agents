set -eu
cd "$(dirname "$0")"
base=$PWD
d=$(mktemp -d)
python3 preserve.py > "$d/a.cpp"
g++ -O3 -march=native -fopenmp -std=c++20 "$d/a.cpp" -o "$d/a"
echo "$d"
(cd "$d"; ./a 7 sorted > "$base/preserved.log" 2>"$base/saved.txt")
cut -d' ' -f1,2 preserved.log | diff -u ../seven/seven.txt -
cmp "$d/digests" ../seven/digests
cp "$d/digests" preserved-digests
echo PASS
