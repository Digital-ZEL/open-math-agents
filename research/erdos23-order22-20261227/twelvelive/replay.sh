#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build bandlive and its dependencies first}"
export LEAN_NUM_THREADS=1
fresh=$(mktemp -d)
python3 -B prepare.py ../ancestors ../parents/proposals.out "$fresh/batch" 23944350916871243 12973141517173835 5922525872063563 10433817232213067
cmp "$fresh/batch/selected.out" selected.out
cmp "$fresh/batch/moves.json" moves.json
python3 compare.py ../eleven/kept11-13.txt ../descent/dead.out ../fourlive ../bandlive .
python3 -B census.py ../ancestors/extra.out ../parents/proposals.out | cmp - census.out
python3 brute.py | cmp - brute.out
python3 audit.py selected.out | cmp - audit.out
python3 generate.py
python3 groups.py ../fourlive/moves.json ../bandlive/moves.json moves.json
python3 grouped.py ../fourlive ../bandlive .
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module KeyGroups
check_module GroupControls
for group in TwelveLeaf TwelveRoot; do
 printf '%s\n' "$group"[0-9]*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
done
for m in NextFour TwelveRoots KeyBundle KeyCount KeyCensus TwelveCut Twelve22; do check_module "$m"; done
