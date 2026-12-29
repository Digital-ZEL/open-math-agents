#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build roots48 and its dependencies first}"
export LEAN_NUM_THREADS=1
fresh=$(mktemp -d)
python3 -B prepare.py ../ancestors ../parents/proposals.out "$fresh/batch" 23943249257759819 10292805922915403 23382493999072331 14919827877987403 9169105039328331 18859241691448395 23925519632761931 19985139450807371
cmp "$fresh/batch/selected.out" selected.out
cmp "$fresh/batch/moves.json" moves.json
python3 compare.py ../eleven/kept11-13.txt ../descent/dead.out ../fourlive ../bandlive ../twelvelive ../sixteenlive ../roots24 ../roots32 ../roots40 ../roots48 .
python3 -B test_erdos23_census.py
python3 -B erdos23_census.py ../ancestors ../parents ../fourlive ../bandlive ../twelvelive ../sixteenlive ../roots24 ../roots32 ../roots40 ../roots48 . | cmp - remaining.json
python3 -B census.py ../ancestors/extra.out ../parents/proposals.out | cmp - census.out
python3 brute.py | cmp - brute.out
python3 audit.py selected.out | cmp - audit.out
python3 generate.py Ember ../ancestors/extra.out ../parents/proposals.out
python3 groups.py
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module

for group in EmberBlock EmberRoot; do
 printf '%s\n' "$group"[0-9]*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
done
for m in EmberNew EmberRoots EmberGroups EmberCount EmberCut Ember22; do check_module "$m"; done
