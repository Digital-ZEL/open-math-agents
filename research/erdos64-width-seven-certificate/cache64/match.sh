set -eu
cd "$(dirname "$0")"
base=$PWD
d=$(mktemp -d)
python3 compare.py > "$d/a.cpp"
g++ -O3 -march=native -fopenmp -std=c++20 "$d/a.cpp" -o "$d/a"
echo "$d"
(cd "$d"; ./a 7 sorted > "$base/matched.log" 2>"$base/compared.txt")
cut -d' ' -f1,2 matched.log | diff -u ../seven/seven.txt -
cmp "$d/digests" ../seven/digests
cp "$d/digests" matched-digests
echo PASS
