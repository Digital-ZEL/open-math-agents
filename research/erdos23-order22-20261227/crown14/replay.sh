#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build oak14 and all dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B test_erdos23_chain.py
python3 -B compare.py
python3 -B gen.py
python3 -B collect.py
python3 -B generate_merge.py Crown OakUnion
sha256sum --quiet -c generated.txt
python3 -B verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module
check_module Crown
check_module CrownControl
python3 -B control.py

printf '%s\n' CrownBlock*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
for m in CrownMasks CrownUnion CrownCoverage Crown22; do check_module "$m"; done
