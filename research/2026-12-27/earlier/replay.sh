#!/usr/bin/env bash
# Invoke from this package in a trusted Mathlib environment.
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --check --quiet SHA256SUMS
python3 verify_examples.py
if [[ "${1:-}" == "--examples" ]]; then exit 0; fi
lean --version | grep 'version 4.33.1'
: "${LEAN_PATH:?Run inside the pinned project with lake env and use an absolute LEAN_PATH}"
d=$(mktemp -d)
trap 'rm -f "$d"/*.olean "$d"/*.lean "$d"/*.log; rmdir "$d" || true' EXIT
cp lean/*.lean "$d/"
cd "$d"
export LEAN_PATH="$d:$LEAN_PATH"
export LEAN_NUM_THREADS=1
for name in Levin FourTerms OddChain Permutation Boundaries; do
  lean "$name.lean" -o "$name.olean"
  leanchecker -v "$name"
done
lean Inspect.lean | tee audit.log
test "$(grep -c 'depends on axioms' audit.log)" -eq 5
if grep -q 'sorryAx' audit.log; then exit 1; fi
