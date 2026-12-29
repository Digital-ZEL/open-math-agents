#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build horizon14 and all dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B audit13.py ../eleven/kept11-13.txt ../descent/dead.out ../eleven/kept12-13.actual | cmp - audit13.json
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

printf '%s\n' SmallBlock*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
for m in SmallMasks More13 CompletePrefixes Both22; do check_module "$m"; done
