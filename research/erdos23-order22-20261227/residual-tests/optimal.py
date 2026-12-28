"""Optional independent check with the Math Harness triangle-cut workflow."""
from witness import decode,Path,Counter
import os,sys,hashlib
sys.path.insert(0,os.path.join(os.environ['H'],'scripts'))
import workflows
print(hashlib.sha256(Path(workflows.__file__).read_bytes()).hexdigest())
out=[]
for line in Path(sys.argv[1]).read_text().splitlines():
    n,E,N=decode(line)
    result=workflows.triangle_cut(22,[list(e) for e in E])
    c=result['colors']
    cost=sum(c[i]==c[j] for i,j in E)
    assert cost==result['minimum_monochromatic']<=17 and result['assignments_visited']==1<<n
    out.append((sum(bit<<i for i,bit in enumerate(c)),cost))
print(Counter(c for s,c in out))
Path(sys.argv[2]).write_text(''.join(f'{s} {c}\n' for s,c in out))
