#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -f "$build"/*.olean "$build"/*.lean "$build"/*.log; rmdir "$build"' EXIT
cp CutToHalf.lean Ten.lean Six.lean Shape.lean "$build/"
cd "$build"
export LEAN_PATH="$PWD:${LEAN_PATH:?Use the matching Mathlib environment}"
lean --version
for name in CutToHalf Ten Six Shape; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean"
  leanchecker -v "$name"
done
printf 'import Shape\n#print axioms SparseHalf.sixShape\n' | lean --stdin | tee audit.log
grep -F "depends on axioms: [propext, Classical.choice, Quot.sound]" audit.log
