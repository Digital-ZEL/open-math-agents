#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build juniper13 and all dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B test_erdos23_chain.py
python3 -B test_erdos23_queue.py
python3 -B test_erdos23_tally.py
python3 -B test_erdos23_preflight.py
python3 -B erdos23_preflight.py .
python3 -B erdos23_tally.py .
python3 -B compare.py
python3 -B gen.py
python3 -B collect.py
python3 -B generate_merge.py Laurel RowanUnion
sha256sum --quiet -c generated.txt
python3 -B verify.py
check_module(){
 local m="${1%.lean}"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
export -f check_module

printf '%s\n' LaurelBlock*.lean | xargs -P "${JOBS:-2}" -n1 bash -ec 'check_module "$1"' _
for m in LaurelMasks LaurelUnion LaurelCoverage Laurel22; do check_module "$m"; done

check_module LaurelRows
check_module LaurelCheck
check_module PoolShards
check_module LaurelParts
python3 -B test_erdos23_groups.py
