#!/usr/bin/env bash
set -euo pipefail
mkdir -p checks
check_group(){
 local m=${1%.lean}
 if lean -DautoImplicit=false -o "$m.olean" "$m.lean" >"checks/$m.build" 2>&1 && leanchecker -v "$m" >"checks/$m.check" 2>&1;then
   echo "$m OK"
 else
   echo "$m failed"; tail -c 300 "checks/$m.build"; return 1
 fi
}
export -f check_group
printf '%s\n' Batch???.lean | xargs -n1 -P "${JOBS:-6}" bash -c 'check_group "$1"' _
