#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -f "$build"/*.olean "$build"/*.lean "$build"/*.log; rmdir "$build"' EXIT
cp ./*.lean "$build/"
cd "$build"
export LEAN_PATH="$PWD:${LEAN_PATH:?Run in the matching Mathlib environment}"
lean --version
for name in CutToHalf Ten Six Eight Profile LowVertex Low Verify Reduction; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean"
  leanchecker -v "$name"
done
lean Audit.lean |tee audit.log
python3 - <<'PY'
import re
found=re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",open('audit.log').read())
assert len(found)==7 and all(set(a.split(', '))=={'propext','Classical.choice','Quot.sound'} for _,a in found)
print('Checked seven axiom reports')
PY
