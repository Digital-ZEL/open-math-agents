#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build sixteenlive and its dependencies first}"
export LEAN_NUM_THREADS=1
fresh=$(mktemp -d)
python3 -B prepare.py ../ancestors ../parents/proposals.out "$fresh/batch" 4796634555155531 1708101544641611 874663123551307 27727633023173707 7618793643902027 9873066318824523 9309021131965515 9870867295568971
cmp "$fresh/batch/selected.out" selected.out
cmp "$fresh/batch/moves.json" moves.json
python3 compare.py ../eleven/kept11-13.txt ../descent/dead.out ../fourlive ../bandlive ../twelvelive ../sixteenlive .
python3 -B test_erdos23_census.py
python3 -B erdos23_census.py ../ancestors ../parents ../fourlive ../bandlive ../twelvelive ../sixteenlive . | cmp - remaining.json
python3 -B census.py ../ancestors/extra.out ../parents/proposals.out | cmp - census.out
python3 brute.py | cmp - brute.out
python3 audit.py selected.out | cmp - audit.out
python3 generate.py
python3 groups.py
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module ExactSlot
check_module LastRow
check_module SlotControls
for group in AtlasLeaf AtlasRoot; do
 printf '%s\n' "$group"[0-9]*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
done
for m in AtlasNew AtlasRoots AtlasGroups AtlasCount AtlasCut Atlas22; do check_module "$m"; done
