set -eu
mkdir -p filters
pids=()
for n in 13 14; do
 split -n r/${PARTS:-3} -d ../ten/eleven$n.txt filters/src$n-
 for f in filters/src$n-??; do
  lean --run Filter11.lean "$n" "$f" > "filters/out${f#filters/src}" & pids+=($!)
 done
done
for p in "${pids[@]}"; do wait "$p"; done
wc -l filters/out*
