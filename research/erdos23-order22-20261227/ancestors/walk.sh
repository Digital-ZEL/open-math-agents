#!/usr/bin/env bash
set -eu
pids=()
workers=${WALKS:-3}
for ((i=0;i<workers;i++));do
 mapfile -t chunk < <(awk -v k="$workers" -v i="$i" 'NR%k==i' roots.actual)
 lean --run Run64.lean "${chunk[@]}" >"pass$i.actual" 2>&1 & pids+=($!)
done
for p in "${pids[@]}";do wait "$p";done
python3 compare.py
