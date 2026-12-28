#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
g++ -O3 -std=c++17 ../eleven/Terminal.cpp -o terminal
cut -d' ' -f1 ../aligned/children.out | ./terminal > children.g6
cut -d' ' -f1 proposals.out > expected.g6
cmp expected.g6 children.g6
g++ -O3 -std=c++17 ../base13/full.cpp -o full
./full < children.g6 > regenerated.actual
python3 audit.py regenerated.actual > refreshed.actual
python3 - <<'PY'
from pathlib import Path
def keys(name):return [line.split()[0] for line in Path(name).read_text().splitlines()]
assert keys('refreshed.actual')==keys('margins.out')
print('Regenerated positive margins for every child')
PY
