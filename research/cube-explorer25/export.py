"""Read the embedded table as JSON, regenerate unique starts and emit checker input."""
import csv
import json
from pathlib import Path
import sys

root = Path(__file__).parent
text = (root/'Cube-explorer.html').read_text()
data, _ = json.JSONDecoder().raw_decode(text.split('const table=',1)[1])
ids = {}
print(sum(len(b['templates']) for b in data))
for i,band in enumerate(data):
    for j,(fixed,moving) in enumerate(band['templates']):
        ids[i,j] = len(ids)
        print(len(fixed),len(moving),*(x for row in fixed+moving for pair in row for x in pair))

with (root/'counts.csv').open() as f:
    counts = list(csv.DictReader(f))
assert [int(r['side']) for r in counts] == list(range(10,211,2))
for entry in counts:
    side = int(entry['side'])
    Q = (side//2)**2
    chosen = {}
    for w in range(1,Q+1,2):
        if Q%w:
            continue
        q = Q//w
        for i,d in enumerate(data):
            if d['q'] > q or d['parity'] not in (None,q%2):
                continue
            c = d['c']
            base = (c*q+1)//2 if d['half'] else c*q
            for b in range(d['lo'],d['hi']+1):
                t = (base+b)*w-w//2
                if t < 1-6*Q:
                    continue
                for a in (t,1-12*Q-t):
                    chosen.setdefault(a,(ids[i,b-d['lo']],q,w,t))
    assert len(chosen)==int(entry['starts'])
    assert 6*Q==int(entry['support'])
    for a,row in chosen.items():
        print(side,a,*row)
