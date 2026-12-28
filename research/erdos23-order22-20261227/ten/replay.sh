#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../nine:$PWD/../trim:$PWD/../star:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
workers=${JOBS:-4}
[[ $workers =~ ^[1-9][0-9]*$ ]]
for m in FixedColumns Spare Strong StrongSplit Fork ForkSplit; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
python3 census.py
python3 generate.py "$workers"
python3 shard.py "$workers"
pids=()
for ((i=0;i<workers;i++)); do
 lean --run Level10.lean job$i > job$i.actual & pids+=($!)
done
for pid in "${pids[@]}"; do wait "$pid"; done
python3 compare.py "$workers"
for n in 13 14; do
 lean --run Filter10.lean "$n" > filtered$n.actual
 lean --run Final10.lean "$n" > final$n.actual
done
python3 audit.py
python3 last.py
for n in 13 14; do diff -u remaining$n.txt remaining$n.actual; done
