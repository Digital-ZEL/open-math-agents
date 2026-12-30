from audit import *
from construct import solve,weights
from copy import deepcopy
def reject(fn,*args):
    try:fn(*args)
    except (AssertionError,ValueError):return
    raise AssertionError('corruption accepted')
q,c=json.load(open('ledger.json'))
a=next(x for x in q if x[1])
assert test(a)==182
bad=deepcopy(a)
bad[2].pop()
reject(test,bad)
bad=deepcopy(a)
next(o for w,o in bad[2][0][1] if len(o)==3)[2][0]+=1
reject(test,bad)
bad=deepcopy(a)
bad[2][0][1].append([10**50,[26,26]])
reject(test,bad)
bad=deepcopy(next(d for d in c if d['duals']))
next(iter(bad['duals'].values()))[0]+=1
reject(check,bad)
bad=deepcopy(c[0])
bad['terms'].append([10**1000,-1,26,26,26])
reject(check,bad)
print('Missing split half, two broken capacity proofs and two bad coefficients rejected')
d=next(x for x in c if x.get('reflection'))
assert check(d)==(455,1)
bad=deepcopy(d)
bad['reflection']=False
reject(check,bad)
print('Reflection certificate requires its ordering condition')
g=json.load(open('example.json'))
m=[g['labels'].count(i) for i in V]
assert len(g['labels'])==21 and sum(2*sum(m[i] for i in t)>21 for t in A)==11
assert max(5*sum(m[i] for i in t) for t in D)<42
assert g['edges']==[[i,j] for i,j in combinations(range(21),2) if (g['labels'][i],g['labels'][j]) in E]
for edges in (g['edges'],g['edges'][::2],[]):
    r=solve(g['labels'],edges)
    u=set(r['subset'])
    assert len(u)==10 and u<=set(range(21))
    assert sum(i in u and j in u for i,j in edges)==r['induced_edges']<=441//50
    if edges==g['edges']:assert r['induced_edges']==4
reject(solve,g['labels'],[[0,1]])
print('21 vertices, 11 heavy sets, 10 selected, 4 edges. Deletion and invalid-label controls passed')
