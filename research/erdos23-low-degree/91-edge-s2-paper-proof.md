# Independent paper audit of the 91-edge `s=2` exclusion

Date: 2026-12-04 UTC. Source: exact Opus 5.5 response `e91-p0-audit.md`. This is a checked paper argument, not a Lean theorem or hosted checker result.

Assume the 91-edge hypotheses and `p=0,s=2`. Then M consists of eight degree-9 vertices and is independent; D has fourteen vertices and 19 internal edges. The D degrees are either thirteen 8s plus one 6, or twelve 8s plus two 7s. Let `c(x)=|N(x)∩M|`. Moving one vertex across the M|D cut gives `19+2c(x)-d(x)>=18`, so every degree-8 x has c>=4, and every degree-6 or degree-7 x has c>=3. For any D edge xy, the M-neighborhoods are disjoint, so `c(x)+c(y)<=8`.

For a degree-8 vertex x with c>=5, no degree-8 D neighbor is possible. In the two-7 case, x has at most two possible D neighbors, while its required D-degree is `8-c`. If c=5, that is 3, impossible; if c=6 or 7, any exceptional neighbor would have c<=2 or 1, contrary to c>=3. Thus c=8. The same argument with one exceptional degree-6 vertex gives c=8 in the other case. Hence every degree-8 vertex has c=4 or 8.

In the two-7 case, an exceptional vertex has c in {3,4,7}. If it has a degree-8 D neighbor, its c<=4. If it has none, its only possible D neighbor is the other exceptional vertex. Then c>=6; c=6 would force that edge and the other exceptional c<=2, so c=7. If `a` degree-8 vertices have c=8, summing all M-D edges gives `4a+c(p)+c(q)=24`. The only divisible-by-four sum from two values in {3,4,7} is 8, so both have c=4 and a=4.

In the one-6 case, the exceptional vertex has c in {3,4,6}: with a degree-8 D neighbor, c<=4; without one, D-degree zero gives c=6. The sum is `4a+c(r)=20`, forcing c(r)=4 and a=4.

Thus four D vertices F have c=8 and no D edges. The other ten D vertices H all have c=4 and have 19 internal edges. An H edge joins complementary four-subsets of M. Consequently every H component is bipartite, with its two sides using complementary M-neighborhoods. H is connected: in the two-7 case all H degrees are 3 or 4, and every component contains a degree-4 vertex and has at least six vertices; in the one-6 case the H degrees are one 2 and nine 4, and every component has at least eight vertices. Two components cannot fit into ten vertices.

Let the M-neighborhood of one H side be T, a four-subset of M. Color `T∪H2∪F` one color and `(M\T)∪H1` the other. Every M-H and H-H edge crosses. Each F vertex meets four M vertices of its own color and four of the other color. The loss is `4*4=16`, contradicting the required minimum 18. Therefore the s=2 row is excluded on paper.

Remaining p=0 91-edge rows: s=0 (six degree-9, sixteen degree-8, e(D)=37) and s=1 (seven degree-9, one degree-7, fourteen degree-8, e(D)=28). The full 91-edge case is still open. The Opus response's speculative `{4,5,5,5,5}` codegree profile in s=0 sums to 24, below its proved lower bound 26, and is discarded.
