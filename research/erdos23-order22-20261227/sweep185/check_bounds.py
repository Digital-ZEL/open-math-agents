"""Direct subset check of the data supplied to the general prefix inequality."""
from pathlib import Path
import json,sys
def check(rows,folder):
    seen=set()
    counts={13:0,14:0}
    inventories={n:set(map(int,(folder/f).read_text().split())) for n,f in [(13,'after13.txt'),(14,'remaining14.txt')]}
    for n,m,s,t,c,v,slack in rows:
        assert (n,m) not in seen and m in inventories[n]
        seen.add((n,m))
        assert 0<=m<2**55 and (s|t)==2047 and (s&t)==0
        left={j for j in range(11) if s>>j&1}
        right=set(range(11))-left
        edges=[{i,j} for bit,(j,i) in enumerate((j,i) for j in range(11) for i in range(j)) if m>>bit&1]
        assert c==sum(len(e&left)==1 for e in edges)
        maximum=0
        for bits in range(2048):
            subset={j for j in range(11) if bits>>j&1}
            if any(e<=subset for e in edges):continue
            J=subset|set(range(11,n))
            value=sum(min(len(J&side),1+len(J-side)) for side in [left,right])
            maximum=max(maximum,value)
        assert maximum==v
        a,b={13:(8,27),14:(7,28)}[n]
        assert slack==36-(2*(b-c)+a*v)>0
        counts[n]+=1
    return counts
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    data=json.loads(Path('sufficient.json').read_text())
    folder=Path(sys.argv[1])
    print(check(data,folder))
    bad=data[0].copy()
    bad[5]-=1
    try:check([bad],folder)
    except AssertionError:print('Rejected understated maximum')
    else:raise AssertionError('accepted bad budget')
