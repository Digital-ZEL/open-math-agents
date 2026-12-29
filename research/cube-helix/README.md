# Eight possible slope patterns for one moving six-cycle

Consider a six-cycle cover at length q=m+f and start T=3q−d for a fixed nonnegative offset d. Here f is fixed. A moving row has six integer labels

    V_j(i) = a_j m + b_j + s_j i,     0 ≤ i < m,

and six more labels T+V_j(i)+V_(j+1)(i), with subscripts cyclic. All coefficients are fixed integers. Require that all 12m labels be distinct in [0,12q) for arbitrarily large m. We allow a bounded number of unused labels. Any full cover with one such moving row and f fixed rows satisfies this requirement.

**Exactly eight slope patterns (a,s) are possible**, up to dihedral symmetry and reversal of i. See patterns.txt for all eight in order. The 54 full templates for offsets 0 through 53 in cube-duet use only patterns 3 and 4, respectively 28 and 26 times. In particular a search confined to the increments (1,1,−2) twice, even up to these symmetries, misses the last two patterns with step sizes 3 and 6.

The sufficiency assertion concerns distinct moving labels with bounded remainder. Completing the remainder by fixed cycles is a separate problem. Neither the prescribed offset 54 nor MO 162476 is claimed solved.

## Why the finite enumeration suffices

Divide labels by m and give each label mass 1/m. The total converges to uniform density one on [0,12] because just 12f labels are missing. Each individual progression has a nonzero step by distinctness and converges by Riemann sums to density 1/|step| between its limiting endpoints. Let V be the first moment of the vertex part. The edge part has first moment 18+2V. Hence 72=18+3V, or V=18. Vertices have mass six and density at most one. Their first moment is minimized uniquely up to null sets by filling [0,6], since moving any positive mass from below six to above six increases it. That minimum is 18. Thus vertices fill [0,6] and edges fill [6,12].

Each directed vertex interval goes from a to a+s in {0,…,6}. Subtract six from the scaled edge endpoints, giving a+a'−3 and a+s+a'+s'−3 for adjacent vertices. On each unit strip require the reciprocal step weights in each group to sum to one. At least one vertex endpoint is zero. By reversing i globally and rotating, take a₀=0. Reversal sends (a,s,b) to (a+s,−s,b−s). The two programs enumerate all choices with this normalization. The C++ recursion inserts a vertex and its incoming edge, pruning overweight strips and closing the cycle at the end. Each group has mass six so the upper bounds force equality. Python separately enumerates multisets of vertex intervals and permutes them to test the edges. Both give the same 35 ordered lists, or 12 symmetry classes.

## Removing four classes and realizing the others

If two limiting intervals overlap in positive length, the original progressions overlap in a region whose length tends to infinity. Their initial terms must differ modulo the gcd of their steps. Otherwise a common term occurs within one lcm by the Chinese remainder theorem. Vertex and edge groups never overlap in positive length. Within each group the common T cancels. For every overlapping pair in these 12 classes, the difference of initial slopes is divisible by the step gcd, as checked in check.py. Thus only the constant residues matter even for a subsequence of m. Normalize b₀=0 for this test by subtracting the same constant from every vertex. This preserves all the relevant differences. Enumerating residues up to the lcm of the absolute steps, at most six here, leaves eight classes. res.py also counts using only the pairwise moduli.

Conversely take any of the listed residue vectors r. Set C=d+6, f=2C and use

    V_j(i) = a_j q + s_j(C+i) + r_j.

Before adding r each vertex lies at least C inside its directed interval scaled by q, since both C+i and q−C−i are at least C. Each edge before adding r_j+r_(j+1)−d has the same property in its edge interval. Vertex corrections are between 0 and 5. Edge corrections lie between −d and 10−d. For d≥3 these are strictly inside the margin C. For smaller offsets use C=d+11 instead. Progressions in touching or separated intervals therefore cannot collide. For overlapping intervals the added slope difference times q and step difference times C vanish modulo the step gcd. The residue test ensures disjointness. This realizes all eight for every m≥1. At d=54 it leaves 1,440 labels for 120 fixed cycles.

## Reproduction

Use Python 3.10+ with assertions enabled and a C++17 compiler. The catalog is copied unchanged from cube-duet.

    g++ -O2 -std=c++17 shape.cpp -o shape
    ./shape > shapes
    python3 res.py
    python3 check.py
    python3 holes.py 7 556 54

The final command returns all unused labels at q=676, T=1974 for class 7. It removes labels individually so any repeated or out-of-range value fails. These are written arguments with exact finite checks.
