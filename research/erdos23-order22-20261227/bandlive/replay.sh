#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build fourlive and its dependencies first}"
export LEAN_NUM_THREADS=1
fresh=$(mktemp -d)
python3 -B prepare.py ../ancestors ../parents/proposals.out "$fresh/batch" 13822512052241483 3379778077885515 5369466725532747 27446151544505419
cmp "$fresh/batch/selected.out" selected.out
cmp "$fresh/batch/moves.json" moves.json
python3 compare.py ../eleven/kept11-13.txt ../descent/dead.out ../fourlive/moves.json
python3 -B census.py ../ancestors/extra.out ../parents/proposals.out | cmp - census.out
python3 brute.py | cmp - brute.out
python3 -B survey.py ../ancestors ../parents/proposals.out | cmp - survey.out
python3 audit.py selected.out | cmp - audit.out
python3 generate.py
python3 fast.py BandLeaf3x11 BandLeaf3x8
python3 split.py BandLeaf3x11 BandLeaf3x8
python3 -B boundaries.py
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module BandStep
for group in BandLeaf BandRoot; do
 printf '%s\n' "$group"*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
done
for m in SplitBandLeaf3x11 SplitBandLeaf3x8 BandControls MissingBand BandFour EightRoots BandCut Band22; do check_module "$m"; done
