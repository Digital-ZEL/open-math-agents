"""Recompute the Yew order-14 survey from the two pinned inventories."""
from pathlib import Path
from collections import Counter
from erdos23_select import select
import sys,hashlib,json
def read(path,sha):
    raw=Path(path).read_bytes()
    if hashlib.sha256(raw).hexdigest()!=sha:raise ValueError('inventory digest')
    return map(int,raw.splitlines())
parents=set(read(sys.argv[1],'631e66e1c8e5005fc063afcd9f760813544c4b7a3b47f6f8faf8b21689f35fa8'))
children=read(sys.argv[2],'ccd9cfb7b8d719645ab9302ee4c9162fc86a0872d20d0a06bc54deca873235ac')
counts=Counter()
reject=[]
last=-1
for m in children:
    if m<=last:raise ValueError('child ordering')
    last=m
    if m%(1<<55) not in parents:continue
    counts['retained']+=1
    r=select(14,12,m)
    counts['selected_'+str(len(r['columns']))]+=1
    if r['budget']<r['baseline']:counts['improved']+=1
    if r['reject']:reject.append(m)
print(json.dumps(dict(counts=dict(counts),rejected=reject),indent=2))
