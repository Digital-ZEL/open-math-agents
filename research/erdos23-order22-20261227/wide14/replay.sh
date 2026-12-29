#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build roots64 and deeper14 and all dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B audit14.py ../deeper14/cases.json ../eleven/kept11-14.txt ../descent/dead.out ../eleven/kept12-14.actual | cmp - audit14.json
python3 -B gen.py
python3 -B collect.py
sha256sum --quiet -c generated.txt
python3 -B verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module PrefixUnion
check_module DecodeControls
printf '%s\n' WideBranch*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
for m in Wider14 Joint14 United64 Unified22; do check_module "$m"; done
