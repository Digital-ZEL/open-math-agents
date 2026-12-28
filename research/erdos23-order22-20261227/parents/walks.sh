#!/usr/bin/env bash
set -euo pipefail
python3 prep.py
for module in Indexed Walk79; do
pids=()
for i in 0 1 2;do
 mapfile -t parents < <(awk -v i="$i" 'NR%3==i {print $1}' "$1")
 lean --run "$module.lean" "${parents[@]}" > "$module$i.actual" & pids+=($!)
done
for p in "${pids[@]}"; do wait "$p"; done
sort -n "$module"[012].actual > "$module.actual"
cmp "$module.actual" "$1"
done
