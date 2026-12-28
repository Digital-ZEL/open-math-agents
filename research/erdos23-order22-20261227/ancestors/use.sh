#!/usr/bin/env bash
set -eu
workers=${WALKS:-3}
pids=()
for ((i=0;i<workers;i++));do
 mapfile -t chunk < <(awk -v k="$workers" -v i="$i" 'NR%k==i' roots.actual)
 lean --run Use64.lean "${chunk[@]}" >"use$i.actual" & pids+=($!)
done
for p in "${pids[@]}";do wait "$p";done
for ((i=0;i<workers;i++));do cat "use$i.actual";done | sort -n >used.actual
cmp used.actual roots.actual
