"""Check all local chord patterns, independently of the suffix search."""
from itertools import combinations
def paths(E,s,t):
 g=[{(i+1)%9,(i-1)%9} for i in range(9)]
 for i,j in E:g[i].add(j);g[j].add(i)
 def dfs(i,S):
  if i==t:yield len(S)
  else:
   for j in g[i]-S:yield from dfs(j,S|{j})
 return set(dfs(s,{s}))

A={(2,), (3,), (1,2,6),(1,3,7),(1,4,8),(1,7,2),(1,8,3),(4,3,7,5,1),(4,3,8,5,1)}
B={(1,), (2,1,5),(2,1,6)}
def geometry(E,target,first):
    d=min(target,9-target)
    def label(v):
        return ((target-v) if target<=4 else (v-target))%9
    assert label(target)==0 and label(0)==d
    chords={frozenset(map(label,e)) for e in E}
    for row in (A if first else B):
        if row[0]!=d:continue
        if all(frozenset(row[k:k+2]) in chords for k in range(1,len(row),2)):
            return True
    return False
def test():
    count=0
    for n in range(5):
        for E in combinations([(i,(i+4)%9) for i in range(9)],n):
            taken=set(sum(E,()))
            if 0 in taken or len(taken)!=2*n:continue
            count+=1
            a={2,3,6,7}
            if taken & a:
                a.update({4,5} if {1,8}<=taken else {1,8})
            b={1,8}|{(2*i)%9 for i in (1,8) if i in taken}
            for first,choices in [(True,a),(False,b)]:
                for t in choices-taken:
                    assert geometry(E,t,first)
                    costs=paths(E,0,t)
                    d=min(t,9-t)
                    if first:
                        allow={1:['259','269'],2:['38'],3:['47'],4:['456789']}[d]
                    else:
                        allow={1:['29'],2:['3678']}[d]
                    assert any(set(map(int,c))<=costs for c in allow),(E,t,first,costs)
    print(count,'local configurations checked')
    assert not geometry([],1,True)
    assert not geometry([],2,False)
    # Independent interval check using direct sets, no antichain reduction.
    levels={frozenset({0})}
    def add(x,c):return frozenset(a+int(b) for a in x for b in c)
    for h in range(1,12):
        levels={add(add(x,a),b) for x in levels for a in ['38','47','259','269','456789'] for b in ['29','3678']}
        if h==4:
            for s in levels:
                for u in ['38','47','259','269','456789']:
                    for v in ['29','38','47','56']:
                        assert add(add(s,u),v)&{16,32,64,128}
        if h==11:
            for s in levels:assert any(set(range(m,2*m+6))<=s for m in s)
        elif h>=5:
            for s in levels:
                for u in ['0','38','47','259','269','456789','29','3678']:
                    for v in ['29','38','47','56']:
                        assert add(add(s,u),v)&{16,32,64,128}
    print(len(levels),'distinct sets of costs at eleven pairs')
if __name__=='__main__':test()
