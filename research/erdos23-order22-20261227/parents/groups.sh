#!/usr/bin/env bash
set -euo pipefail
build_group(){
 local m=${1%.lean}
 lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker -v "$m"
}
export -f build_group
printf '%s\n' Group??.lean | xargs -n1 -P "${JOBS:-5}" bash -c 'build_group "$1"' _
