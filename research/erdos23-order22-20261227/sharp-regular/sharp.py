"""Test the second graph without a solver or an optimized pivot."""
from graphs import read,Path,Counter
if not __debug__:raise RuntimeError('Enable assertions')
d,missing=list(read(Path('records.txt').read_text()))[1]
assert missing==[[2,12],[3,18],[4,17]]
N=[0]*22
for i,j in d['edges']:
    N[i]|=1<<j
    N[j]|=1<<i
# Fix vertex 21 outside the set. Count at the endpoint inside the set.
histogram=Counter(sum((N[i]&~S).bit_count() for i in range(21) if S>>i&1) for S in range(1<<21))
assert sum(histogram.values())==2097152 and max(histogram)==61
print('Sharp nonsaturated example',sum(histogram.values()),'cuts checked,',histogram[61],'optimal cuts,',77-max(histogram),'minimum loss')
