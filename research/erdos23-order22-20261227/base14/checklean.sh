#!/usr/bin/env bash
set -euo pipefail
export LEAN_NUM_THREADS=1
: "${PREVIOUS:=../universal-cuts}"
: "${JOBS:=2}"
export LEAN_PATH="$PWD:$PREVIOUS:${LEAN_PATH:?Supply the pinned Mathlib build}"
python3 build.py
python3 packed.py
sha256sum --quiet -c sources.sha256
for name in Cert14 Masks14; do cp "$PREVIOUS/$name.olean" .; done
printf '%s\n' Extra14B*.lean | sed 's/\.lean$//' | xargs -P "$JOBS" -n1 bash batch.sh
bash checkProject ExtraTable
bash checkProject Additional
