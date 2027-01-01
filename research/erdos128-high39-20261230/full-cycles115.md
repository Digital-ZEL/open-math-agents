# Four-cycles through a full edge at 115 edges

Suppose a maximal triangle-free graph on 28 vertices has 115 edges and maximum degree nine, with every fourteen vertices spanning at least sixteen edges. Call a degree-nine vertex full. Use the [residual result](profile.md) that the rows outside the closed neighborhood of every full vertex span 40 edges.

Let x and y be adjacent full vertices. Write A and B for their respective neighborhoods after removing the other endpoint. Both are independent, disjoint eight-sets. Let Z be the ten remaining vertices.

**At least 23 edges join A to B. Equivalently, xy lies in at least 23 four-cycles. The ten vertices of Z span at least five edges.**

## Proof

Write q for the number of edges between A and B. Each full vertex has independent neighbors whose degrees sum to 115 − 40 = 75. In particular the degree sum on B is 66. Its edges to y account for eight and its edges to A account for q, leaving 58 − q edges from B to Z. The same holds for A. The residual at x is B together with Z, so Z spans q − 18 edges.

Let a and b be the two smallest degrees from B into Z, in increasing order. Take all of Z, both endpoints, and the two corresponding vertices of B. The fourteen-set condition gives

    q − 18 + 3 + a + b ≥ 16.

Hence a + b ≥ 31 − q. The other six degrees into Z sum to at most (58 − q) − (31 − q) = 27. Each is at least b, so b ≤ 4 by integrality. Thus 31 − q ≤ a + b ≤ 8, proving q ≥ 23. Each crossing edge completes exactly one four-cycle through xy.

## At equality

If q = 23 then a = b = 4. Every vertex of B sees at least four members of Z, and exactly three units of excess above four are distributed among the eight vertices. In particular at least five see exactly four. The same applies to A.

In the [support notation](start115.md) at x, the column indexed by y is B. Its weight sum is 8 + q, hence at least 31. When it equals 31 no weight exceeds five, since each vertex already sees at least four vertices in Z. Any six entries must sum to at least 22 by adding the eight neighbors of x other than y to these six independent rows. Thus the two largest entries sum to at most nine. The only possible sorted columns of sum 31 are

    24444445    33444445    34444444

In particular if fewer than five rows at x have weight four, every full edge at x lies in at least 24 four-cycles. These are necessary conditions only.
