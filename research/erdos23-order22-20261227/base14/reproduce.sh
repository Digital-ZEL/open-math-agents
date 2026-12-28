#!/usr/bin/env bash
set -euo pipefail
: "${JOBS:=4}"
: "${PREVIOUS:=../universal-cuts}"
g++ -O3 -std=c++17 -march=native run.cpp -o run
g++ -O3 -std=c++17 samples.cpp -o samples
head -1 weights14 | ./samples
python3 gen.py "$JOBS"
python3 replay_sweep.py "$JOBS"
python3 collect.py "$PREVIOUS/all14"
python3 build.py
python3 packed.py
sha256sum --quiet -c sources.sha256
