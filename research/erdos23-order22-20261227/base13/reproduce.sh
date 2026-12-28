#!/usr/bin/env bash
set -eu
python3 verify87.py
g++ -std=c++17 -O3 negative.cpp -o negative
./negative
g++ -std=c++17 -O3 -march=native audited.cpp -o audited
mkdir -p parts
for i in {0..9}; do
  "${GENG:-nauty-geng}" -tD7 13 18:27 "$i/10" >"parts/$i.g6" 2>"parts/$i.gen"
done
bash audit.sh
python3 totals.py
