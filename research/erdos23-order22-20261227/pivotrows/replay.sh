#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:${LEAN_PATH:?Build pairbound and its dependencies first}"
export LEAN_NUM_THREADS=1
python3 -B select_rows.py
python3 -B audit.py > audit.actual
cmp audit.out audit.actual
python3 generate.py
python3 genmix.py
python3 separator.py
python3 combine.py
sha256sum --quiet -c generated.txt
python3 verify.py
check_module(){
 local m="$1"
 lean -s65536 -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
}
for m in PivotRows MixedRows TightRows WideRow RowSplit;do check_module "$m";done
lean -DautoImplicit=false ControlRows.lean
lean -DautoImplicit=false DegreeControl.lean
python3 batches.py > batches.actual
LC_ALL=C sort batches.actual |cmp - batches.out
for m in NewRows444 MixedList AllRows;do check_module "$m";done
lean --run ReadRows.lean > lists.actual
python3 table.py lists.actual |cmp - table.out
check_module PivotRows22
