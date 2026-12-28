#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
sha256sum --quiet -c sources.sha256
cut -d' ' -f2 ../eleven/locations.out |sort -n -u > roots.actual
cmp roots.out roots.actual
cp parents.out parents.actual
cut -d' ' -f1 ../aligned/children.out >old.actual
python3 - <<'PY'
from pathlib import Path as P
def load(path):return set(map(int,P(path).read_text().split()))
assert load('old.actual') < load('parents.actual')
assert load('parents.actual')-load('old.actual')==load('new.out')
PY
g++ -O3 -std=c++17 ../eleven/Terminal.cpp -o terminal
./terminal <new.out >extra.g6
cut -d' ' -f1 extra.out >supplied.g6
cmp extra.g6 supplied.g6
cat extra.out ../parents/proposals.out >all.actual
mkdir -p audit
split -d -n l/6 all.actual audit/block
pids=()
for f in audit/block??;do python3 ../parents/audit.py "$f" >"$f.margin" & pids+=($!);done
for p in "${pids[@]}";do wait "$p";done
cat audit/block??.margin >margins.actual
(cd ../eleven && bash compile.sh)
bash native.sh ../eleven
python3 summary.py
cmp summary.out summary.actual
sha256sum --quiet -c sources.sha256
