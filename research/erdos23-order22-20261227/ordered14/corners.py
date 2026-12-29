from pathlib import Path as P
from itertools import combinations
a,b,c,d=[set(map(int,open(f))) for f in ('rejected','ordered.txt','capacity.txt','meet.txt')]
def visit(m,k,path):
    adj=[set() for i in range(k)]
    for i in range(k):
        for j in range(i):
            if (m>>(i*(i-1)//2+j))&1:
                adj[i].add(j); adj[j].add(i)
    first=max(min([i]+list(adj[i])) for i in range(k))
    avail=[i for i in range(first,k) if len(adj[i])<3]
    for s in range(1,4):
        for xs in combinations(avail,s):
            if any(j in adj[i] for i,j in combinations(xs,2)):continue
            x=sum(1<<i for i in xs)
            p=[x]+path
            for i in range(1,k):
                if tuple(j in xs for j in range(i))>tuple(j in adj[i] for j in range(i)):
                    yield (p,[(i,k)])
                    break
            else:
                if k==12:yield from visit(m+(x<<66),k+1,p)
                else:assert m.bit_count()+s<18
if __name__=="__main__":
 for i,m in enumerate(sorted(b-a-c-d)):
    name='Corner'+str(i)
    P(name+'.lean').write_text(f'''import DeepRows
import DuoSeven
/-! Two further rows, using only single-swap hints. -/
namespace {name}
set_option maxHeartbeats 900000000
set_option maxRecDepth 180000
def moves : DeepRows.Table := {list(visit(m,12,[]))}
theorem excluded : ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧
    PrefixTree.slice H 12 = DuoSeven.unpack {m} :=
  DeepRows.exclude 0 rfl moves 2 12 _ (by decide +kernel)
end {name}
''')
