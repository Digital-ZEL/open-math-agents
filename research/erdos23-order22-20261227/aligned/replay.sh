#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
echo '831fc5891fccad1b36bdc7d2066d40cd672a2fd3219a97538c9221843e49e90e  ../universal-cuts/Cert13.lean
dccda24b6231f6809ac96e865c79e83682105d9eff6f2bd6b5fc8dff38e817b7  ../universal-cuts/Masks13.lean' | sha256sum -c -
python3 generate.py ../base13/Bare87.lean ../eleven/locations.out
sha256sum --quiet -c sources.sha256
python3 audit.py > margins.actual
cmp margins.out margins.actual
python3 totals.py
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD"
for m in Cert13 Masks13;do
 (cd ../universal-cuts && lean -DautoImplicit=false -o "$LEAN_PATH/$m.olean" "$m.lean")
 leanchecker -v "$m"
done
lean -DautoImplicit=false -o Aligned.olean Aligned.lean
leanchecker -v Aligned
