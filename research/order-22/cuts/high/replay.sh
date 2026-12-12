#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
cp High.lean Low.lean Scope.lean "$tmp"
cp ../../criteria/LowVertex.lean Reduction22.lean "$tmp"
cd "$tmp"
export LEAN_PATH="$PWD:${LEAN_PATH:?Run in the pinned Mathlib environment}"
lean --version
for name in High Low Scope LowVertex Reduction22; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean"
  leanchecker -v "$name"
done
printf 'import Scope\n#print axioms Scope.bothEnds\n#check Scope.bothEnds\n' | lean --stdin | tee report.txt
grep -F "depends on axioms: [propext, Classical.choice, Quot.sound]" report.txt
