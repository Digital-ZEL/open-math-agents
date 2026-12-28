#!/usr/bin/env bash
set -eu
for file in Range64_??.lean;do
 m=${file%.lean}
 while read -r dep;do
   while [[ ! -s "$1/$dep.olean" ]];do
     if [[ ${WAIT_BATCHES:-0} != 1 ]];then echo "Build $dep first";exit 1;fi
     sleep 15
   done
 done < <(awk '/^import Batch/{print $2}' "$file")
 lean -DautoImplicit=false -o "$m.olean" "$file"
 leanchecker -v "$m"
done
lean -DautoImplicit=false -o Mass64.olean Mass64.lean
leanchecker -v Mass64
