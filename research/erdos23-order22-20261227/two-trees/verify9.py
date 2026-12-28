from pathlib import Path as P
from ast import literal_eval
from choose9 import tree,find
if not __debug__:raise RuntimeError
data=literal_eval(P('LastRow.lean').read_text().split('def proposed : List (ℕ × ℕ) :=')[1].split('def sampleProposal')[0].strip())
wins=[find(k) for k in tree(9,7)]
assert len(wins)==12 and min(m for _,m,_ in wins)>0
assert data==[(k,s) for k,m,s in wins]
assert data[0][0]==28611441545878815638016
print('All twelve proposals pass independent exhaustive verification')
