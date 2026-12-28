from pathlib import Path
import networkx as nx
src=Path("Batch.in").read_text()
for n,f,count in [(13,'first.w',87),(14,'t14.w',9)]:
    data=[]
    seen=set()
    for line in Path(f).read_text().splitlines():
        key,stage,*terms=line.split()
        assert key not in seen and stage=='2' and terms and len(terms)%2==0
        seen.add(key)
        G=nx.from_graph6_bytes(key.encode())
        assert len(G)==n and 18<=G.size()<=27 and max(dict(G.degree()).values())<21-n and not any(nx.triangles(G).values())
        rows=[sum(1<<y for y in G[x]) for x in range(n)]
        cuts=[(int(s.removeprefix('S')),int(w)) for s,w in zip(terms[::2],terms[1::2])]
        assert len(dict(cuts))==len(cuts) and all(0<=s<2**n and w>0 for s,w in cuts)
        data.append('(#'+str(rows)+', '+str(cuts)+')')
    assert len(data)==count
    src+='\nset_option maxRecDepth 8000 in\nset_option maxHeartbeats 8000000 in\n#eval runBatch '+str(n)+' [\n'+',\n'.join(data)+']\n'
Path("Batch.lean").write_text(src)
