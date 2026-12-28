#!/usr/bin/env bash
set -euo pipefail
bash verify.sh
export LEAN_PATH="$PWD:$PWD/higher/dense:$PWD/wide" LEAN_NUM_THREADS=1
export JOBS=${JOBS:-2}
cat > check-one.sh <<'SH'
set -eu
m=$1
echo "$m"
lean -DautoImplicit=false -o "$m.olean" "$m.lean"
leanchecker -v "$m"
SH
bash check-one.sh Cert14
bash check-one.sh Masks14
(cd higher/dense && bash ../../check-one.sh Cert13 && bash ../../check-one.sh Masks13)
for d in . higher/dense wide; do
 (cd "$d"
  printf '%s\n' *B[0-9][0-9][0-9][0-9].lean | sed 's/\.lean$//' | xargs -P "$JOBS" -n 1 bash "$OLDPWD/check-one.sh"
  for table in *Table.lean; do bash "$OLDPWD/check-one.sh" "${table%.lean}"; done
 )
done
bash check-one.sh NewRows
