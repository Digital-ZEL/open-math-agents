# A two-row inequality at 112 edges

In the [112-edge setting](endpoint112.md), every two rows P satisfy **f(P) ≥ 4**, where f is the weight sum plus the number of induced edges. This removes 12233 from the [five remaining lists](joint112.md). Thus the entries below four are restricted to **22223, 123333, 222333 or 1333333**. In 123333 the one and the two must be adjacent.

## Proof

Suppose p = f(P) ≤ 3. For each of the sixteen other rows i put c(i) = w(i) + deg_P(i). With d the sum of degrees in the residual and e the number of induced edges, the pair deletion bound gives

    Σ c(i) = 63 − p + d(P) − e(P) ≤ 75 − p.

Each c is at least 6−p by the triple inequality. At most five costs are at most four. Indeed any six such rows contain an independent triple by triangle-freeness and R(3,3) = 6. Adjoining that triple to P would give five rows with f at most 3+12 = 15.

For p ≤ 2 the sum is therefore at least 5·4+11·5 = 75, exceeding 75−p since p is positive. For p = 3 there can be at most one cost of three, since two give a four-set with f at most 3+3+3+1 = 10, violating the four-row bound. The sum is at least 3+4·4+11·5 = 74, exceeding 72. This proves the inequality.

## Application to the labeled graphs

Every row of weight one must see every row of weight two. Repeat the [light graph enumeration](endpoint112.md) through step 5 and keep precisely the labeled graphs having those edges. In increasing weight order, label the rows starting at one. For 12233 test edges 12 and 13, and for 123333 test edge 12 alone.

| Light weights | After step 5 | After required edges |
|---|---:|---:|
| 12233 | 8 | 0 |
| 123333 | 203 | 172 |

For an explicit check on 12233, choose one of the two weight-two rows and call it u. Let A consist of u and the two threes. The one sees all of A. The other weight-two row sees either all of A or any two of A. There are no other edges. These 2·4 graphs are exactly the eight outputs and each misses a required edge.

Two labeled searches agreed on both rows of the table. The four surviving lists are necessary candidates only.
