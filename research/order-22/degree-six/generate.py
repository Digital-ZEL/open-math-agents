"""Generate small, ordered DIMACS clause sets. The all-positive degree lower
bounds are only used in phase B, after proving neighbor regularity globally."""
from itertools import combinations as subsets
from pathlib import Path
import subprocess,sys
def cases():
    for z,maximum in [(0,8),(1,6),(2,5)]:
        for k in range(1 if z==0 else 0,maximum+1):
            b=max(0,15-3*z-2*k)
            if (z,k) in [(0,1),(1,0),(1,2)]: b+=1
            yield f'A{z}{k}',[0]*z+[1]*k+[2]*b,False
    for k in (0,2):
        yield f'B1{k}',[0]+[1]*k+[2]*(12-2*k)+[3]*(2+k),True
def formula(w,full):
    V=range(len(w))
    edges={p:i for i,p in enumerate(subsets(V,2),1)}
    def edge(i,j):return edges[min(i,j),max(i,j)]
    c=[]
    for tri in subsets(V,3):
        c.append([-edges[p] for p in subsets(tri,2)])
    for i in V:
        row=[edge(i,j) for j in V if i!=j]
        bound=6-w[i]
        for s in subsets(row,bound+1):c.append([-x for x in s])
        if full and w[i]>0:
            assert len(V)==15
            c.extend(subsets(row,len(row)-bound+1))
    for five in subsets(V,5):
        need=10-sum(w[i] for i in five)
        if need>0:
            c.extend(subsets([edges[p] for p in subsets(five,2)],11-need))
    for i in range(1,len(w)-1):
        if w[i]==w[i+1]:c.append([edge(0,i),-edge(0,i+1)])
    return c
def generate():
    for key,w,full in cases():
        c=formula(w,full)
        data=f'p cnf {len(w)*(len(w)-1)//2} {len(c)}\n'+''.join(' '.join(map(str,r))+' 0\n' for r in c)
        target=Path(sys.argv[1])
        target.mkdir(exist_ok=True)
        p=target/(key+'.cnf')
        p.write_text(data)
        r=subprocess.run(['cadical','-q','--no-binary','--lrat',str(p),str(p.with_suffix('.lrat'))],capture_output=True)
        print(key,len(w),len(c),r.returncode,flush=True)
        if r.returncode!=20:raise RuntimeError(r.stdout[-500:]+r.stderr[-500:])
if __name__=='__main__':generate()
