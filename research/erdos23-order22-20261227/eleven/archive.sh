#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
sha256sum --quiet -c sources.sha256
python3 - "$1" <<'PY'
from pathlib import Path
import hashlib,json,sys
if not __debug__:raise RuntimeError
entries=json.loads(Path('../all-bases/previous13.json').read_text())
assert len(entries)==10
for i,row in enumerate(entries):
 for col,ext in enumerate(['g6','checked'],4):
  assert hashlib.sha256((Path(sys.argv[1])/f'{i}.{ext}').read_bytes()).hexdigest()==row[col]
PY
pids=()
for i in {0..9};do
 nauty-labelg -qg "$1/$i.g6" | sort -S 96M -T finals > "finals/archive$i.sort" & pids+=($!)
done
for p in "${pids[@]}";do wait "$p";done
sort -m finals/archive?.sort > finals/archive.sorted
cmp finals/tree.sorted finals/archive.sorted
sha256sum finals/archive.sorted
