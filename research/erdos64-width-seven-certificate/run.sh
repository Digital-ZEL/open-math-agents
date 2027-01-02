#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
umask 077
d=$(mktemp -d)
cp -R lean edge64 "$d/"
cp -R modules.txt "$d/"
cd "$d"
python3 - <<'PY'
from pathlib import Path
import json,re
for key,s in json.load(open('edge64/prefix.json')).items():
 if not re.fullmatch(r'(link64/certificate/[LW]|raw64/commands/M|free64/data/P)[0-6]',key):raise ValueError(key)
 p=Path(key);p.parent.mkdir(exist_ok=True,parents=True);p.write_bytes(bytes.fromhex(s))
PY
sha256sum -c edge64/inputs.sha256
python3 edge64/stream.py 6 | cmp - edge64/stream.txt
python3 edge64/cross.py | cmp - edge64/cross.log
python3 edge64/generate.py 4 | cmp - lean/Concrete64.lean
python3 edge64/join.py | cmp - lean/Join64.lean
echo 'Six layers reconstructed. Literal declarations match.'
if [[ ${1:-} == quick ]]; then exit 0;fi
cd lean
export LEAN_PATH="$PWD:${LEAN_PATH:?Set LEAN_PATH to the absolute Mathlib library paths}"
while read -r name; do
 echo "Checking $name"
 lean -DautoImplicit=false -o "$name.olean" "$name.lean"
 if [[ ${1:-} == kernel ]]; then leanchecker -v "$name"; fi
done <../modules.txt
lean --run EdgeStream64.lean <../edge64/stream.txt >../actual
cmp ../actual ../edge64/stream.log
cd ..
bash edge64/controls.sh | cmp - edge64/controls.log
echo 'All checks passed.'
