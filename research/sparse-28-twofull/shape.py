"""Enumerate the seven light rows without the column search."""
from itertools import combinations

def verify():
    vertices = set(range(7))
    ones = {0, 1}
    threes = vertices - ones
    subsets = [set(s) for k in (3, 4, 5) for s in combinations(range(7), k)]
    count = 0
    adj = [set() for _ in vertices]

    def grow(i):
        nonlocal count
        if i == 7:
            common = adj[0] & adj[1]
            special = threes - common
            assert 1 not in adj[0] and len(common) == 3 and len(special) == 2
            assert len(adj[0]) == len(adj[1]) == 4
            assert all(adj[u] == ones for u in common)
            assert all(adj[u] & threes == special - {u} for u in special)
            for bits in range(128):
                t = {u for u in vertices if bits >> u & 1}
                if any(adj[u] & t for u in t):
                    continue
                def fee(s):
                    return sum(1 if u in ones else 3 for u in s) + sum(len(adj[u]&s) for u in s)//2
                if all(fee(s)+4+len(t&s) >= {3:11,4:16}[len(s)] for s in subsets if len(s)<5):
                    assert t & ones
            count += 1
            return
        for bits in range(1 << i):
            t = {u for u in range(i) if bits >> u & 1}
            if len(t)>4 or any(len(adj[u]) == 4 or adj[u]&t for u in t):
                continue
            adj[i] = t
            for u in t:
                adj[u].add(i)
            def valid(s):
                cost = sum(1 if u in ones else 3 for u in s) + sum(len(adj[u]&s) for u in s)//2
                return cost >= {3:6,4:11,5:16}[len(s)]
            if all(valid(s) for s in subsets if max(s)==i):
                grow(i+1)
            for u in t:
                adj[u].remove(i)
            adj[i] = set()
    grow(0)
    assert count == 20
    print(count, 'light labelings, every weight-four row meets a one')

if __name__ == '__main__':
    verify()
