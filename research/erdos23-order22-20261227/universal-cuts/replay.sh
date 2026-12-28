#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH="$PWD:${LEAN_PATH:?Run in the environment of the pinned Mathlib checkout}"
export LEAN_NUM_THREADS=1
python3 generate.py
python3 independent.py
python3 batches.py
python3 combine.py
python3 strength.py
python3 nine.py
sha256sum -c sources.sha256 --quiet
if [ -n "${1:-}" ]; then python3 families.py "$1"; fi
for n in 13 14; do
  for k in Cert Masks Columns Average Just; do
    bash checkProject "$k$n"
  done
done
python3 pool.py "${JOBS:-2}" 0
for n in 13 14; do bash checkProject "AllUni$n"; done
bash checkProject GraphCost
for n in 13 14; do
  bash checkProject "GraphLift$n"
  bash checkProject "Applications$n"
done
bash checkProject NineBetter
