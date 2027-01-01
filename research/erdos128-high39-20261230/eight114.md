# At least seven edges outside eight light rows at deficit ten

Assume the [order-28 setup](light114.md). The graph is maximal triangle-free of maximum degree nine, with 114 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x whose closed neighborhood leaves eighteen rows T spanning 40 edges. A row has weight equal to its number of neighbors among the nine neighbors of x.

Suppose exactly eight rows L have weight below four and the sum of the shortfalls from four is ten. Write U = T minus L. Let p, e and h count edges inside L, inside U and across the partition, respectively.

**Then p ≥ 9, e ≥ 7 and h ≤ 24. If e = 7 then p = 9, the light weights are 22333333 and every vertex in U has degree at most four in T.** Thus for light weights 13333333 we have e ≥ 8 and h ≤ 23. The existence of graphs at these bounds remains open.

## Reduction

Positivity follows by maximality, so the two displayed weight lists exhaust the possibilities. Every five light rows together with the nine neighbors of x give weight sum plus internal edges at least sixteen. In particular no five are independent, so every light vertex has at most four neighbors in L by triangle-freeness.

Generate labeled light graphs in fixed weight order. The new vertex chooses an independent set of earlier neighbors. Check the degree limit and every newly completed five-set. The minimum p found for both lists is nine.

Write y(i) for the number of neighbors of light vertex i in U. For any triple S in L, adjoining x to U and S gives

    e + y(S) + edges(S) ≥ 16,

where y(S) is the sum on S. Summing over triples gives 56e + 21h + 6p ≥ 896, or 35e ≥ 56 + 15p since p+e+h = 40. Thus e ≥ 6. For e in {6,7} enumerate nonnegative y with sum 40−p−e subject to the degree cap and every triple inequality. Check each triple when its last value is assigned. The only surviving edge counts are e = 7 and p = 9.

For u in U let M be its independent neighborhood in L and d its degree in T. Replace u in U by a four-set Q in L and adjoin x. Deleting u loses d−|M| edges in U and |M ∩ Q| cross edges. Hence

    d ≤ y(Q) + edges(Q) − 9 + |M minus Q|.

For each surviving graph and vector, every independent M has minimum right side over Q at most four. Degrees in T on U sum to 2e+h = 38, so at most two vertices of U have degree below four. Thus every i with y(i) > 2 must occur in some M permitting degree four. This last necessary test removes the entire first weight list.

## Reproduction

Compile the block with GCC using C++17 and optimization. The first eight columns count labeled graphs at p = 9 through 16. The last two count graph-vector pairs before and after the degree-four test. Distinct labelings are retained. A surviving pair need not extend to a graph.

```text
1260 12600 26460 22890 9450 3150 560 35 2520 0
3540 27300 51480 36030 13200 3600 560 35 4620 2640
```

```cpp
#include <algorithm>
#include <iostream>
using namespace std;

int g[8], w[8], y[8], edges[256], weight[256], hits[256];
int graphs[17], seven, kept, e, p;
int sizeOf(int s) { return __builtin_popcount(s); }

bool covers() {
    int possible = 0;
    for (int s=1; s<256; ++s)
        hits[s] = hits[s&(s-1)] + y[__builtin_ctz(s)];
    for (int m=0; m<256; ++m) if (!edges[m]) {
        int bound = 9;
        for (int q=0; q<256; ++q) if (sizeOf(q)==4)
            bound = min(bound, hits[q]+edges[q]-9+sizeOf(m&~q));
        if (bound>4) throw "unexpected degree";
        if (bound==4) possible |= m;
    }
    for (int i=0; i<8; ++i)
        if (y[i]>2 && !(possible & (1<<i))) return false;
    return true;
}

void assignHits(int i, int left) {
    if (i==8) {
        if (left) return;
        if (e!=7 || p!=9) throw "unexpected edge counts";
        ++seven;
        if (covers()) ++kept;
        return;
    }
    int low = 0;
    for (int j=0; j<i; ++j) for (int k=0; k<j; ++k)
        low = max(low, 16-e-edges[(1<<i)|(1<<j)|(1<<k)]-y[j]-y[k]);
    for (y[i]=low; y[i]<=min(left,9-w[i]-sizeOf(g[i])); ++y[i])
        assignHits(i+1,left-y[i]);
}

void build(int i, int count) {
    if (i==8) {
        ++graphs[count];
        p = count;
        if (p<9) throw "unexpected light graph";
        for (e=6; e<=7; ++e)
            if (35*e>=56+15*p) assignHits(0,40-e-p);
        return;
    }
    for (int m=0; m<(1<<i); ++m) {
        if (edges[m] || sizeOf(m)>4) continue;
        bool ok = true;
        for (int j=0; j<i; ++j)
            if ((m>>j&1) && sizeOf(g[j])==4) ok = false;
        if (!ok) continue;
        for (int s=0; s<(1<<i); ++s) {
            int t = s|(1<<i);
            edges[t] = edges[s]+sizeOf(m&s);
            weight[t] = weight[s]+w[i];
            if (sizeOf(s)==4 && edges[t]+weight[t]<16) {
                ok = false;
                break;
            }
        }
        if (!ok) continue;
        g[i] = m;
        for (int j=0; j<i; ++j) if (m>>j&1) g[j] |= 1<<i;
        build(i+1,count+sizeOf(m));
        for (int j=0; j<i; ++j) g[j] &= ~(1<<i);
    }
}

int main() {
    for (int first : {1,2}) {
        fill(w,w+8,3);
        w[0] = first;
        w[1] = 4-first;
        fill(graphs,graphs+17,0);
        seven = kept = 0;
        build(0,0);
        for (int j=9; j<=16; ++j) cout << graphs[j] << ' ';
        cout << seven << ' ' << kept << '\n';
    }
}
```
