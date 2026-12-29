"""Recover each label pattern for the record within the stated finite search."""
from counts import offsets,count_top
from near import certificate
from inverse import endpoint_path
from trees import TABLE
if not __debug__:raise ValueError('enable assertions')
k=8580495
q=k*k
a=offsets(k)
assert len(a)==len(set(a))==59143
assert count_top(k)==(len(a),True)
for i,d in enumerate(a):
    p=certificate(q,d)
    assert p is not None and p['start']==3*q-d
    if i%250==0:
        assert endpoint_path(TABLE,q,3*q-d)
print(2*k,len(a),6*q,3*q-a[-1],3*q-a[0])
