"""Exact checks. No optimizer or third-party libraries are required."""
from fractions import Fraction as Q
from pathlib import Path
import json, math, sys

def edges(row):
    return [x+y for x,y in zip(row,row[1:]+row[:1])]

def canonical(v):
    return min(tuple(r[i:]+r[:i]) for u in (v,[(a+s,-s) for a,s in v])
               for r in (u,u[::-1]) for i in range(6))

def holes(v,b,f,D):
    # Center each intercept by adding (1-step)/2. D = d + 1/2.
    a,s=map(list,zip(*v))
    h=[Q(0)]*12+[12*f]
    for x,t,c in zip(a+[3+i for i in edges(a)],s+edges(s),b+[z+3*f-D for z in edges(b)]):
        assert 0<=x<=12 and 0<=x+t<=12 and t
        h[x]+=Q(c,t)
        h[x+t]-=Q(c,t)
    return h

def check(rec,K):
    v=rec['v']
    assert len(v)==6
    w=list(map(Q,rec['w']))
    assert len(w)==13
    for i in range(10):
        for j in range(10-i):
            assert w[i]+w[j]+2*w[3+i+j]>=0
    # Equality on the eight coordinate vectors proves equality of linear forms.
    for r in range(8):
        z=[int(j==r) for j in range(8)]
        h=holes(v,z[:6],*z[6:])
        assert sum(x*y for x,y in zip(w,h))==K*z[6]-z[7]
    # Matching solution in the real pair-count relaxation.
    h=holes(v,list(map(Q,rec['b'])),1,K)
    for i,j,c in rec['t']:
        assert 0<=i<=j and i+j<=9 and Q(c)>0
        h[i]-=Q(c)/2
        h[j]-=Q(c)/2
        h[i+j+3]-=Q(c)
    assert not any(h)

def catalog(path,classes):
    seen={}
    for rec in json.loads(Path(path).read_text()):
        if rec['slope']!=6:continue
        for j,(fixed,moving) in enumerate(rec['templates']):
            row,=moving
            f=len(fixed)
            d=-rec['lo']-j
            v=list(zip([x for x,y in row],[1,1,-2]*2))
            k,K=classes[canonical(v)]
            assert d not in seen and d+Q(1,2)<=K*f
            seen[d]=k
            b=[y+Q(1-s,2) for (x,y),(_,s) in zip(row,v)]
            h=holes(v,b,f,d+Q(1,2))
            for cycle in fixed:
                a=[x for x,y in cycle]
                for x in a+[3+u for u in edges(a)]: h[x]-=1
            assert not any(h)
    assert sorted(seen)==list(range(54))
    assert list(seen.values()).count(3)==28 and list(seen.values()).count(4)==26
    print('Verified 54 catalog height identities and bounds')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    data=json.loads(Path(__file__).with_name('certificates.json').read_text())
    slopes=[6,6,4,Q(54,17),Q(21,5),Q(30,7),6,9]
    classes={}
    for k,(rec,K) in enumerate(zip(data,slopes,strict=True),1):
        check(rec,K)
        classes[canonical(list(map(tuple,rec['v'])))]=(k,K)
        print(k,K,math.ceil(Q(109,2)/K))
    assert len(classes)==8
    for key in ['w','b']:
        bad=dict(data[0])
        bad[key]=['0']+bad[key][1:]
        try:check(bad,6)
        except AssertionError:pass
        else:raise AssertionError('corrupt certificate passed')
    print('Verified all eight pairs of certificates and rejected both corruptions')
    if len(sys.argv)>1:catalog(sys.argv[1],classes)
