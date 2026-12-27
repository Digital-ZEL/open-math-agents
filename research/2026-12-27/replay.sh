#!/usr/bin/env bash
# From the extracted package. Full proof replay requires pinned Lean and Mathlib.
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
sha256sum --check --quiet SHA256SUMS
python3 verify.py
if [[ "${1:-}" == "--examples" ]]; then exit 0; fi
lean --version | grep 'version 4.33.1'
: "${LEAN_PATH:?Use an absolute LEAN_PATH from a pinned Lake environment}"
export LEAN_NUM_THREADS=1
python3 verify.py --lean
