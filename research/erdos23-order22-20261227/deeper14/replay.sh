#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build roots24 and all dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B audit14.py ../eleven/kept11-14.txt ../descent/dead.out ../eleven/kept12-14.actual | cmp - audit14.json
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
check_module DeepRows
printf '%s\n' DeepBlock*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
for m in DeepControls Deeper14 Extended14 Deep22; do check_module "$m"; done
