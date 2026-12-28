#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
g++ -O3 -std=c++17 ../base13/full.cpp -o full
./full <extra.g6 >regenerated.actual
python3 ../parents/audit.py regenerated.actual >renewed.actual
python3 - <<'PY'
from pathlib import Path as P
def keys(name):return [l.split()[0] for l in P(name).read_text().splitlines()]
assert keys('renewed.actual') == keys('margins.actual')[:63027]
print('Validated regenerated proposals for the 63,027 new terminal masks')
PY
