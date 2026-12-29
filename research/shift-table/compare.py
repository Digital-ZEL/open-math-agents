"""Compare the table to all published search fingerprints through six shifts."""
from itertools import product
from shift_table import shift_table

# PR 59, research/shift-excess/results.txt at commit 01ccfc6642084b9ef45612a4b5d1549ad1918196.
expected = {2: (2, 2000008), 3: (36, 15183261664606205815), 4: (840, 15007415914999743971), 5: (24640, 924111027028319532), 6: (874800, 8883319614954431807)}
for m,pair in expected.items():
    n = digest = 0
    for gaps in product(range(1,m),*(range(m+3*i-3) for i in range(1,m))):
        ds = []
        for g in gaps:
            ds.append(g+(ds[-1] if ds else 0))
        v = shift_table(ds)["excess"]
        digest = (digest*1000003+v+1) % (1<<64)
        n += 1
    if (n,digest) != pair:
        raise ValueError((m,n,digest))
    print(m,n,digest,flush=True)
