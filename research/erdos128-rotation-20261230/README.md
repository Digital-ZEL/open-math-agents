# A cyclic template for sparse halves on C13(1,5)

Consider any graph with vertices assigned labels modulo 13. Allow edges only between labels differing by ±1 or ±5. Write mᵢ for the sizes and N for their sum. A sufficient condition for a sparse half is

    150 mᵢ mⱼ ≤ N² for every allowed label pair.

This includes all uniform blow-ups, some unequal ones and any edge deletions. The argument is elementary and uses the uniform pattern suggested by the target cost 3/169 in the [problem discussion](https://lefttosolve.com/p/Erdos128.erdos_128/agent.txt). No novelty claim. The template argument below is outside Lean.

## Proof

Take all thirteen rotations of (0,0,2,0,0,2,1,0,2,2,0,2,2), dividing entries by two to obtain weights. Each label averages 1/2 since the integer entries sum to 13. Hence one rotation has mass at least N/2.

For the displayed integer pattern, the contributing unordered label pairs are (5,6), (6,11), (8,9) and (11,12), with products 2, 2, 4 and 4 respectively, using zero-based labels. Rotations preserve allowed pairs. Thus the weighted edge sum is at most (12/4)N²/150 = N²/50. Apply the [rounding lemma](../erdos128-rounding-20261229/) to obtain at least floor(N/2) vertices inducing at most N²/50 edges.

The base graph has independence number 4, degree 4 and 26 edges. Its complete uniform blow-ups have independence ratio 4/13 since occupied groups must form an independent set. This is below the 2/5 independent-set criterion. The pair condition allows some variation while remaining below this criterion, for example six groups of size 9 followed by seven of size 10. Any independent set has size at most 40 there.

## Checks

    sha256sum -c sources.sha256
    python3 -B audit13.py
    python3 -B rotate.py <example.json

The executable checks the actual complete blow-up cost of every rotation of sufficient mass, so it can succeed beyond the sufficient condition. It expects zero-based labels and a simple edge list. It is incomplete. On labels 7 through 12 with one vertex each, no rotation passes even though labels 7, 9 and 11 form an independent half.
