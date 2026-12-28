#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
python3 verify.py
export LEAN_PATH="$PWD:${LEAN_PATH:?Include the built descent and ancestors dependencies}"
export LEAN_NUM_THREADS=1
python3 choose.py ../descent/dead.out
cmp plain.out ../descent/plain.out
python3 census.py ../eleven/kept11-13.txt |cmp - census.out
python3 generate.py
python3 direct.py
sha256sum --quiet -c generated.txt
replay_module(){
 local m="$1"
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
for m in PairCapacity Single Unique Direct Extra Outside;do replay_module "$m";done
python3 run.py
python3 walks.py
for m in EmptyMasks WalkRest Certified Outside22;do replay_module "$m";done
lean -DautoImplicit=false Controls.lean
