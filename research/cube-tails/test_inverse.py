from inverse import endpoint_path,verify_endpoint
from trees import TABLE,flat,build
from copy import deepcopy
from verify import check

def reject(table,q,t,p):
    try:
        verify_endpoint(table,q,t,p)
    except ValueError:
        return
    raise AssertionError('invalid certificate accepted')

count=0
for q in range(1,101):
    bits=flat(q)
    for t in range(1,3*q+1):
        assert bool(endpoint_path(TABLE,q,t))==bool(bits>>t&1),(q,t)
        count+=1
print(count,'exact comparisons')
p=endpoint_path(TABLE,11449,48)
assert p and len(p)>1
for n,t in [(214,48),(214,-137435),(52,1997)]:
    assert check(n,t,build(n,t))==3*n*n//2
r,i,j,w=p[0]
bad=deepcopy(TABLE)
bad[i]['templates'][j][0][0][0][1]+=1
reject(bad,11449,48,p)
reject(TABLE,11449,48,((r,i,j,w+1),)+p[1:])
reject(TABLE,11449,48,p[:-1])
reject(TABLE,11449,49,p)
assert endpoint_path(TABLE,676,1995) is None
assert endpoint_path(TABLE,250000,43)
print('Three dense checks, four corruptions and large-side search passed.')
