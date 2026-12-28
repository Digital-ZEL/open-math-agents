set -euo pipefail
"$1/enumerate" 13 11 roots.actual >raw.actual
"$1/cap" 13 raw.actual | sort -n >middle.actual
cmp middle.actual parents.actual
mkdir -p native
split -n r/5 -d parents.actual native/p
pids=()
for f in native/p??; do "$1/enumerate" 13 12 "$f" >"$f.end" & pids+=($!); done
for p in "${pids[@]}"; do wait "$p";done
sort -n native/*.end >terminal.actual
cut -d' ' -f1 margins.actual|sort -n >expected.actual
cmp terminal.actual expected.actual
wc -l raw.actual middle.actual terminal.actual
