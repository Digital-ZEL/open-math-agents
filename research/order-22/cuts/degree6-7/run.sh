#!/bin/bash
set -euo pipefail
export LC_ALL=C
: "${geng:=nauty-geng}"
export geng
mkdir -p main
g++ -std=c++17 -O3 -march=native pass.cpp -o fast
one(){
 set -euo pipefail
 local n=$1 i=$2 p=main/$1-$2
 if [[ -f "$p.ok" ]];then return;fi
 "$geng" -t -D$((20-n)) "$n" "18:$((n*(20-n)/2))" "$i"/128 2> "$p.log" | ./fast "$n" 2>"$p.cnt" > "$p.left"
 awk '/^>Z/{print $2}' "$p.log" > "$p.ok"
}
export -f one
for i in $(seq 0 127); do echo "15 $i"; echo "14 $i"; done | xargs -n2 -P "${JOBS:-9}" bash -c 'one "$@"' _
