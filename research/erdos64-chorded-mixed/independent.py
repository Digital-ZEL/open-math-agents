"""Enumerate by subsets and bijections. Check retained internal paths independently."""
from itertools import combinations, permutations
from pairs import cases
from ctypes import CDLL,c_int
cycle=CDLL('./mixed.so').cycle

def costs(g,x,y):
    stack=[(x,1<<x)]
    found=set()
    while stack:
        u,m=stack.pop()
        if u==y:found.add(bin(m).count('1'))
        else:
            for v in g[u]:
                if not (m>>v)&1:stack.append((v,m|(1<<v)))
    return tuple(sorted(found))

for kind,n,chords,threshold in [('P',7,[],3),('D',7,[(0,2)],3),('T',9,[(0,4)],3),('N',9,[(0,4),(2,6)],2)]:
    table={E:(A,row) for E,A,row in cases(kind) if len(E)>=threshold}
    left=sorted(set(range(n))-set(sum(chords,())))
    right=[10,11,12,14,15,16,17]
    for k in range(threshold,min(len(left),7)+1):
        count=0
        for subset in combinations(left,k):
            if kind=='P' and 0 not in subset:continue
            for seq in permutations(right,k):
                E=list(zip(subset,seq))
                links=chords+[(9,13)]+E
                flat=sum(links,())
                if cycle(2+int(n==9),len(links),(c_int*len(flat))(*flat)):continue
                count+=1
                A,row=table.pop(tuple((i,j-9+n) for i,j in E))
                g={i:set() for i in [*range(n),*range(9,18)]}
                for start,size in [(0,n),(9,9)]:
                    for i in range(size):links.append((start+i,start+(i+1)%size))
                for u,v in links:g[u].add(v);g[v].add(u)
                ports={i if i<n else i-9+n:i for i in g if len(g[i])==2}
                assert A and sorted(ports)==A
                for i,j in combinations(A,2):
                    assert row[i,j]==row[j,i]==costs(g,ports[i],ports[j])
        print(kind,k,count)
        if not count:break
    assert not table
