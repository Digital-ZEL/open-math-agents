from pathlib import Path
import collections
if not __debug__:raise RuntimeError
from deeper import choices
def check(m):
    e=m.bit_count()
    if 18<=e<=28:return True
    assert e<18
    opts=choices(m)
    d=[0]*12
    for i in range(12):
        v=m>>(i*(i-1)//2)&((1<<i)-1)
        d[i]+=v.bit_count()
        while v:
            j=(v&-v).bit_length()-1
            d[j]+=1
            v&=v-1
    single=sum(1<<j for j,x in enumerate(d) if x+1==d[0])
    opts=sorted((x for x in opts if x.bit_count()<=d[0]),key=int.bit_count,reverse=True)
    for i,x in enumerate(opts):
        if e+2*x.bit_count()+1<18:break
        for y in opts[i:]:
            cur=e+x.bit_count()+y.bit_count()
            if cur+1<18:break
            if x&y&single:continue
            if cur>=18 or (not x&y and x.bit_count()<d[0]):return True
    return False

def verify(children,raw,earlier):
    prior=set(map(int,raw.splitlines()))
    excluded=set()
    counts=collections.Counter()
    for line in children.open():
        m=int(line)
        if m%2**55 not in prior:continue
        if not check(m):excluded.add(m)
        else:counts[m%2**55]+=1
    extra=list(map(int,Path('seven.txt').read_text().split()))
    assert set(earlier)<=excluded and sorted(excluded-set(earlier))==extra
    assert len(excluded)==1917 and len(prior-counts.keys())==2
    assert all(counts[m%2**55]>0 for m in extra)
    return len(excluded)
