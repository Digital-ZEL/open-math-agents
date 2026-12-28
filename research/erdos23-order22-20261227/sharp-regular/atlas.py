"""Independent base catalogue using the NetworkX Graph Atlas at order seven."""
import networkx as nx
from pathlib import Path
from bases import canonical
def build():
    seen=set()
    for h in nx.graph_atlas_g():
        if len(h)!=7 or any(nx.triangles(h).values()):continue
        for s in range(128):
            if any(s>>i&1 and s>>j&1 for i,j in h.edges()): continue
            rows=[sum(1<<j for j in h[i]) + ((s>>i&1)<<7) for i in range(7)]+[s]
            # Keep a different labeling for the second search.
            c=canonical(rows)
            if c in seen:continue
            seen.add(c)
            yield rows
    assert seen=={tuple(map(int,r.split())) for r in Path('bases.txt').read_text().splitlines()}
if __name__=='__main__':
    vals=list(build())
    print(nx.__version__,len(vals),'bases verified by the graph atlas')
    Path('atlas.txt').write_text(''.join(' '.join(map(str,v))+'\n' for v in vals))
