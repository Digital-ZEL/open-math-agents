from itertools import combinations
def maximal(n,T):
    # Maximal cliques of compatibility graph, vertices with forbidden loops removed.
    V={i for i in range(n) if (2*i)%n not in T}
    nbr={i:{j for j in V if i!=j and (i+j)%n not in T} for i in V}
    def rec(A,P,X):
        if not P:
            if not X:yield A
            return
        u=max(P|X,key=lambda i:len(P&nbr[i]))
        for v in sorted(P-nbr[u]):
            yield from rec(A|{v},P&nbr[v],X&nbr[v])
            P.remove(v)
            X.add(v)
    yield from rec(set(),V,set())
def test(w,T):
    n=2*w
    count=0
    for A in maximal(n,T):
        count+=1
        direct=[]
        for i in range(1,w):
            B={x for x in range(n) if (x-i)%n in A and (x+i)%n in A}
            if not B:break
            S={(x+y)%n for x in B for y in B}
            if not any((x+2)%n in S for x in S):
                if any(j==i-2 for j,_ in direct):break
                direct.append((i,B))
        else:
            if not direct or set.intersection(*(x for i,x in direct)):
                return count,(A,direct)
    return count,None
# Independent enumeration: split by parity, grow compatible subsets
# using all bit masks, and check maximality by testing each unused bit.
def independent(w,T):
    n=2*w
    halves=[]
    for parity in (0,1):
        values=list(range(parity,n,2))
        valid=bytearray(1<<w)
        valid[0]=1
        conflicts=[sum(1<<j for j,y in enumerate(values) if (x+y)%n in T)
                   for x in values]
        for mask in range(1,1<<w):
            bit=mask&-mask
            valid[mask]=valid[mask-bit] and not (conflicts[bit.bit_length()-1]&mask)
        halves.append([frozenset(x for j,x in enumerate(values) if mask>>j&1)
                       for mask in range(1<<w) if valid[mask] and
                       all(mask>>j&1 or not valid[mask|(1<<j)] for j in range(w))])
    return {x|y for x in halves[0] for y in halves[1]}

def possible(w,A):
    # Independently test each proposed direct centre h. A nondirect site
    # needs four values, with replacement, whose pair sums differ by two.
    n=2*w
    forced=[]
    for i in range(1,w):
        B={x for x in A if (x+2*i)%n in A}
        if not B:return False
        diffs={(x-y)%n for x in B for y in B}
        if not any((2-d)%n in diffs for d in diffs):
            forced.append(i)
    return any(all((h-i)%n in A and (h+i)%n in A and i+2 not in forced
                   for i in forced) for h in range(n))

def run():
    checked=skipped=total=0
    for w in range(1,15):
        n=2*w
        for u in range(0,n,2):
            T={u*2**j%n for j in range(n)}
            if 0 in T:
                skipped+=1
                continue
            M=independent(w,T)
            other=list(maximal(n,T))
            assert len(M)==len(other) and M==set(map(frozenset,other))
            assert all(not possible(w,A) for A in M)
            assert test(w,T)==(len(M),None)
            checked+=1
            total+=len(M)
    print('zero orbits, nonzero orbits, maximal sets',skipped,checked,total)
    # A witness against extending the abstract residue lemma to w=15.
    A={0,1,2,3,11,12,13,14,15,16,21,22,23}
    assert all((x+y)%30 not in (10,20) for x in A for y in A)
    assert possible(15,A)
    for i in range(1,15):
        B={x for x in range(30) if (x-i)%30 in A and (x+i)%30 in A}
        S={(x+y)%30 for x in B for y in B}
        assert any((s+2)%30 in S for s in S)
    print('w=15 abstract obstruction confirmed')
if __name__=='__main__':run()
