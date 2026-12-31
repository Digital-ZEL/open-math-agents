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

def orbit(w):
    n=2*w
    start=pow(2,n,n)
    T={start*2**j%n for j in range(n)}
    # A different initial power beyond the transient only rotates the orbit.
    for k in range(n,2*n+1):
        assert {pow(2,k+j,n) for j in range(n)}==T
    return T

def run():
    total=zero=0
    for w in range(1,24):
        n=2*w
        T=orbit(w)
        if 0 in T:
            assert T=={0} and w&(w-1)==0
            zero+=1
            continue
        A=independent(w,T)
        other=list(maximal(n,T))
        assert len(A)==len(other) and A==set(map(frozenset,other))
        assert all(not possible(w,B) for B in A)
        assert test(w,T)==(len(A),None)
        total+=len(A)
        print(w,sorted(T),len(A))
    print('zero orbits and total maximal sets',zero,total)

    # The obstruction in PR 126. Testing it explicitly also catches accidental
    # reversion to the old, offset-dependent target orbit.
    A={0,1,2,3,11,12,13,14,15,16,21,22,23}
    sums={(x+y)%30 for x in A for y in A}
    assert possible(15,A) and not sums&{10,20}
    assert orbit(15)=={2,4,8,16} and orbit(15)<=sums
    print('modulus 30 control passed')

    # Abstract obstruction at w=24. Two direct positions share centre 6.
    A={0,1,2,3,4,5,7,10,17,18,19,20,21,23,24,26,33,34,35,36,37,39,42}
    assert orbit(24)=={16,32} and possible(24,A)
    assert not {(x+y)%48 for x in A for y in A}&orbit(24)
    forced=[]
    for i in range(1,24):
        B={x for x in range(48) if (x-i)%48 in A and (x+i)%48 in A}
        sums={(x+y)%48 for x in B for y in B}
        if not any((s+2)%48 in sums for s in sums):
            forced.append(i)
            assert 6 in B
    assert forced==[4,20]
    print('modulus 48 abstract obstruction passed')
if __name__=='__main__':run()
