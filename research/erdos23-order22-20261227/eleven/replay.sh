#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../ten:$PWD/../nine:$PWD/../trim:$PWD/../star:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
for m in OpenSetBound OpenScreen OpenSplit; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
bash compile.sh
for n in 13 14;do ./enumerate "$n" 10 ../ten/remaining$n.txt >run$n.actual;done
python3 match.py
python3 live.py
lean --run Level11.lean live >live.actual
diff -u <(sed 's/$/ false/' live.jobs) live.actual
python3 hints.py 3
python3 split.py 4
pids=()
for i in {0..3}; do lean --run Level11.lean job$i >job$i.actual & pids+=($!); done
for pid in "${pids[@]}";do wait "$pid";done
python3 empty.py 4
bash runfilters.sh
python3 verify.py 11
for n in 13 14;do cmp kept11-$n.txt kept11-$n.actual;done
