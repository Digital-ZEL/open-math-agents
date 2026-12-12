"""Direct enumeration of all candidate subsets. No solver needed."""
import itertools as it,json,math,sys
from pathlib import Path
def verify(path):
    g=json.loads(Path(path).read_text())
    n=g['vertices']
    assert n==22
    V=range(n)
    adj=[set() for i in V]
    for a,b in g['edges']:
        assert a in V and b in V and a!=b and a not in adj[b]
        adj[a].add(b);adj[b].add(a)
    assert all(not adj[a]&adj[b] for a,b in g['edges'])
    result={'edges':len(g['edges']),'degrees':list(map(len,adj)),
            'unsaturated_pairs':[[a,b] for a,b in it.combinations(V,2) if a not in adj[b] and not adj[a]&adj[b]]}
    for k in [9,10,11]:
        best=1000;ways=0;checked=0;best_extend=0
        for t in it.combinations(V,k):
            s=set(t)
            cost=sum(a in s and b in s for a,b in g['edges'])
            checked+=1
            if cost<best:
                best=cost;ways=0;witness=t;best_extend=0
            if cost==best:
                ways+=1
                if k==10:
                    best_extend=max(best_extend,min(len(adj[i]&s) for i in V if i not in s))
        assert checked==math.comb(22,k)
        result[k]=dict(checked=checked,minimum=best,attainers=ways,first=witness)
        if k==10:result[k]['worst_minimum_added_cost']=best_extend
    return result
if __name__=='__main__':
    for name in ['doubled','tight']:
        z=verify(name+'.json')
        assert z[9]['minimum']>=2 and z[10]['minimum']<=5 and z[11]['minimum']<=9
        Path(name+'-oracle.json').write_text(json.dumps(z,indent=2)+'\n')
        print(name,z,flush=True)
