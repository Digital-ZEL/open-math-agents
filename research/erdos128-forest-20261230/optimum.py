"""Enumerate all 13-subsets of a pair, using bit masks for each side."""
from verify import V,E
from itertools import combinations
import json
def optimum(r):
    groups=[[sum(1<<i for i in t) for t in combinations(V,k)] for k in range(14)]
    counts=[sum((m>>i)&(m>>j)&1 for i,j in E) for m in range(8192)]
    best=105
    checked=0
    for k in range(14):
        for left in groups[k]:
            rows=[r[i] for i in V if left>>i&1]
            checked+=len(groups[13-k])
            for right in groups[13-k]:
                c=counts[left]+counts[right]
                if c>=best:continue
                for mask in rows:
                    c+=(mask&right).bit_count()
                    if c>=best:break
                best=min(c,best)
    return best,checked
if __name__=='__main__':
 print(optimum(json.load(open('example.json'))['links'][0][2]))
