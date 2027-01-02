set -eu
umask 077
cd "$(dirname "$0")"
mkdir -p certificate
d=$(mktemp -d)
python3 generate.py >"$d/a.cpp"
g++ -O3 -march=native -std=c++20 -fopenmp "$d/a.cpp" -o "$d/run"
(cd certificate; "$d/run" 7 all >../generate.log)
cut -d' ' -f1,2 generate.log |diff -u ../seven/seven.txt -
python3 - <<'PY'
import hashlib,pathlib
D=pathlib.Path
refs=D('../seven/digests').read_text().splitlines()
assert len(refs)==60
for i,h in enumerate(refs):assert hashlib.sha256((D('certificate')/f'L{i}').read_bytes()).hexdigest()==h
print('All 60 stored layers match')
PY
