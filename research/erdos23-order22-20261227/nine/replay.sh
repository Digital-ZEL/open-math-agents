#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
export LEAN_PATH="$PWD:$PWD/../trim:$PWD/../star:$PWD/../adaptive:$PWD/../frontier:$PWD/../two-trees:${LEAN_PATH:?Activate pinned Mathlib}"
export LEAN_NUM_THREADS=1
python3 build9.py
for m in Hints9 Base9 TailBound TailSplit Layer9 TailTrials; do
 lean -DautoImplicit=false -o "$m.olean" "$m.lean"
 leanchecker -v "$m"
done
lean Boundary9.lean > boundary.actual
diff -u boundary.out boundary.actual
checkSide() {
 local src=$1 dst=$2
 lean "$src.lean" > "$dst.actual" && diff -u "$dst.out" "$dst.actual"
}
pids=()
for n in 13 14; do
 checkSide Run$n nine$n & pids+=($!)
 checkSide Tail$n tail$n & pids+=($!)
done
for p in "${pids[@]}"; do wait "$p"; done
python3 audit.py
