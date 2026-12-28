"""Sanity checks independent of the weighted search."""
from pathlib import Path
from collections import Counter
import json
def validate():
    here=Path(__file__).resolve().parent
    stats=json.loads((here/'statistics.json').read_bytes())
    seen=Counter()
    for f in ['families.txt','extra.txt']:
        for line in (here/f).read_text().splitlines():
            key=line.split()[0]
            n=ord(key[0])-63
            m=sum((ord(x)-63).bit_count() for x in key[1:])
            assert n in (13,14) and 18<=m<=27
            stage='thirteen' if n==13 else ('fourteen' if m<27 else 'top')
            assert (f=='extra.txt')==(stage=='fourteen')
            seen[stage]+=1
    assert set(stats)==set(seen)=={'thirteen','fourteen','top'}
    for k,r in stats.items():
        assert sum(r['partitions'])==r['generated']==sum(r['screen'])
        assert r['screen'][-1]==r['separation'][0]
        assert r['separation'][1]==r['direct'][0]==r['audit'][0]
        assert r['direct'][-2]==r['audit'][-1]==seen[k] and r['direct'][-1]==0
    print(sum(r['generated'] for r in stats.values()),'base graph records;',sum(seen.values()),'explicit cuts')
