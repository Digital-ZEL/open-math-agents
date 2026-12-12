#!/bin/bash
set -euo pipefail
: "${geng:=nauty-geng}"
export geng
mkdir -p census
seq 0 60 | xargs -P "${JOBS:-12}" -I% bash -c '"$geng" -tuv -D5 15 18:37 %/61 2> census/%.log'
python3 - <<'PY'
import re,collections,pathlib,json
tot=collections.Counter()
for i in range(61):
 s=pathlib.Path('census/%d.log'%i).read_text()
 assert f'class={i}/61' in s
 c={int(j):int(k) for k,j in re.findall(r'^>C (\d+) graphs with (\d+) edges',s,re.M)}
 assert sum(c.values())==int(re.search(r'^>Z (\d+) graphs generated',s,re.M)[1])
 tot.update(c)
print(dict(sorted(tot.items())))
print('n=15 count-only total',sum(tot.values()))
assert sum(tot.values())==json.load(open('expected.json'))['15']
pathlib.Path('recount.json').write_text(json.dumps(dict(sorted(tot.items())),indent=2)+'\n')
PY
