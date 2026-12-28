#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build pivotrows and its dependencies first}"
export LEAN_NUM_THREADS=1
python3 compare.py ../eleven/kept11-13.txt ../descent/dead.out
python3 -B frontier.py ../ancestors ../parents/proposals.out | cmp - frontier.out
python3 -B census.py ../ancestors/extra.out ../parents/proposals.out | cmp - census.out
python3 audit.py selected.out | cmp - audit.out
python3 generate.py
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module LiveBranch
for group in LeafLive RootLive; do
 printf '%s\n' "$group"*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
done
for m in Controls MoreControls FourLive LiveCut Live22; do check_module "$m"; done
