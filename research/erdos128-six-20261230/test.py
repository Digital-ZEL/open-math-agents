from construct import *
from itertools import combinations,product
from verify import check,load,six_regions
from collections import Counter
from copy import deepcopy
if not __debug__:raise RuntimeError
def graph(m):
    labels=[i for i in V for _ in range(m[i])]
    edges=[[i,j] for i,j in combinations(range(len(labels)),2) if abs(labels[i]-labels[j]) in (1,5,8,12)]
    return dict(labels=labels,edges=edges)
def count(m):return sum(2*sum(m[i] for i in s)>sum(m) for s in A)
def confirm(data):
    ans=solve(**data)
    s=set(ans['subset'])
    n=len(data['labels'])
    assert len(s)>=n//2 and s<=set(range(n))
    assert sum(i in s and j in s for i,j in data['edges'])==ans['induced_edges']<=n*n//50
    return len(s),ans['induced_edges']
tight=[2,2,1,0,0,0,1,2,1,0,0,0,1]
assert graph([4,2,1,1,1,2,1,1,2,1,1,1,1])==json.load(open('example.json'))
assert count(tight)==2 and confirm(graph(tight))==(5,2)
print('Equality control, 5 vertices and 2 edges')
for k,extra in enumerate([(),(0,0,1,2,5),(0,0,1),(0,0,1,2,10),(0,0,1,5),(0,0,1,1,2,5),(0,0,0,1,5,8)]):
    m=[1+extra.count(i) for i in V]
    assert count(m)==k and max(5*sum(m[i] for i in s) for s in D)<2*sum(m)
    g=graph(m)
    print(k,'heavy, order',sum(m),'selected and induced',confirm(g))
    g['edges']=g['edges'][::2]
    confirm(g)
tot=Counter()
for m in product(range(2),repeat=13):
    k=count(m)
    if k>6 and 5*max(sum(m[i] for i in s) for s in D)<2*sum(m):continue
    w=weights(m)
    assert all(0<=a<=1 for a in w)
    z=[a*b for a,b in zip(m,w)]
    assert 2*sum(z)==sum(m)
    assert 50*sum(z[i]*z[j] for i,j in combinations(V,2) if j-i in (1,5,8,12))<=sum(m)**2
    tot[min(7,k)]+=1
print('Binary checks by heavy count, 7 means at least seven',sorted(tot.items()))
data=load()
d=next(x for x in data if x['heavy']==[0,1])
for mode in range(3):
    bad=deepcopy(d)
    if mode==0:bad['terms'][0][0]=-1
    if mode==1:bad['terms']=[t for t in bad['terms'] if t[1]<0]
    if mode==2:next(t for t in bad['terms'] if t[1]<0)[0]*=10**30
    try:check(bad)
    except AssertionError:pass
    else:raise AssertionError('corruption accepted')
print('Three damaged certificates rejected')
# Check the group law used in the coefficient symmetrization.
assert all(tuple(p[i] for i in q) in P for p in P for q in P)
# Direct numerical evaluation with integers at signed inputs. For the
# cancellation certificates the equality holds even off their valid cone.
from verify import acts,image
for d in data:
    h=tuple(d['heavy'])
    if not any(k>=39 for _,_,*rest in d['terms'] for k in rest):continue
    for y in (list(range(-6,7)),[1,3,8,2,7,4,2,1,12,8,2,14,3],tight):
        n=sum(y)
        total=0
        for g,act in zip(P,acts):
            if image(act,h)!=h:continue
            x=[y[i] for i in g]
            L=[(2*sum(x[i] for i in s)-n)*(1 if k in h else -1) for k,s in enumerate(A)]
            L+=x+[2*n-5*sum(x[i] for i in s) for s in D]
            for w,r,*t in d['terms']:
                if r==-1:u=-w
                elif r>=52:
                    k,j=divmod(r-52,13)
                    B=set(A[k])-{j}
                    z=2*sum(x[a]*x[b] for a,b in E if a in B and b in B)
                    z+=(n-2*sum(x[i] for i in B))*sum(x[i] for i in B if abs(i-j) in (1,5,8,12))
                    u=w*(n*n-25*z)
                else:
                    v=[x[i] for i in P[r]]
                    z=2*(v[8]*v[9]+v[11]*v[12])+(n-2*sum(v[i] for i in [2,5,8,9,11,12]))*(v[5]+v[11])
                    u=w*(n*n-25*z)
                for i in t:u*=L[i]
                total+=u
        assert total==0
print('Group closure and direct cancellation checks passed')
frontier=json.load(open('six.json'))
six_regions(frontier)
checked=0
for h,kind,m in frontier:
    if kind!='witness':continue
    assert [i for i,s in enumerate(A) if 2*sum(m[j] for j in s)>sum(m)]==h
    w=weights(m)
    assert all(0<=a<=1 for a in w)
    z=[a*b for a,b in zip(m,w)]
    assert 2*sum(z)==sum(m)
    assert 50*sum(z[i]*z[j] for i,j in combinations(V,2) if j-i in (1,5,8,12))<=sum(m)**2
    checked+=1
assert checked==823
print(checked,'strict interior witnesses checked')
for kind in ['excluded','witness']:
    broken=deepcopy(frontier)
    x=next(row for row in broken if row[1]==kind)[2]
    x[:]=[0]*len(x)
    try:six_regions(broken)
    except AssertionError:pass
    else:raise AssertionError('invalid region accepted')
print('Two damaged orbit records rejected')
# Equality and failure at the independentFill threshold.
def fill_ok(n,i,j,edges):
    s,t=set(i),set(j)
    return (not s&t and 5*len(s)>=2*n and 2*(len(s)+len(t))>=n
            and not any({a,b}<=s or {a,b}<=t for a,b in edges)
            and 2*sum({a,b}<=s|t for a,b in edges)<=len(s)*len(t))
assert fill_ok(10,range(4),[4],[[0,4],[1,4]])
assert not fill_ok(10,range(4),[4],[[0,4],[1,4],[2,4]])
assert not fill_ok(10,range(4),[4],[[0,1]])
print('Independent fill threshold controls passed')

from twelve import audit
s,terms=json.load(open('split.json'))[0]
assert audit(range(12),s,terms)==91
for mode in range(2):
    bad=deepcopy(terms)
    if mode==0:next(opt for w,opt in bad if len(opt)==3)[2][0]+=1
    else:bad.append([10**100,[26,26]])
    try:audit(range(12),s,bad)
    except AssertionError:pass
    else:raise AssertionError('bad split accepted')
star=[11]+[4]*12
assert count(star)==12
print('Split controls passed, 59-vertex example',confirm(graph(star)))
