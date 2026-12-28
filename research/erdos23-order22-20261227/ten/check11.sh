#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 ahead.py "${JOBS:-4}"
g++ -O3 -std=c++17 -Wall -Wextra -o extend11 extend.cpp
./extend11
python3 crosscheck.py > census11.actual
diff -u census11.out census11.actual
for n in 13 14; do
 diff -u eleven$n.txt eleven$n.actual
 diff -u dead$n.txt dead$n.actual
done
