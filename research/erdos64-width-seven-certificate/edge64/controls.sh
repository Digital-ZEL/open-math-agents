set -euo pipefail
d=$(mktemp -d)
python3 - "$d" <<'PY'
import sys
from pathlib import Path
lines=Path("edge64/stream.txt").read_text().splitlines()
for j in range(4):
 head=lines[:3]
 if j==0: head[2]='|'
 if j==1: head[1]='1 1 1 0 4 5 5'
 if j==2: head[2]=head[2].replace("3 0 1 2 3","3 1 1 2 3")
 if j==3: head[2]=head[2][:-2]+'1|'
 assert head!=lines[:3]
 Path(sys.argv[1],str(j)).write_text('\n'.join(head)+'\n')
PY
cd lean
for i in 0 1 2 3; do
 if lean --run EdgeStream64.lean <"$d/$i" >"$d/result" 2>&1;then exit 1;fi
 grep -Fx 'uncaught exception: failed 0 0' "$d/result"
done
