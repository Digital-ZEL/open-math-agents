# Order four with a prescribed start

Let the 48 axis-parallel line sums of an integer $4\times4\times4$ array be exactly the integers from $a$ to $a+47$. Each occurs once. Write $s$ for the number of nonzero cells.

The following intervals have exact minimum support as shown. The 124 arrays for the tabulated starts in [four.json](../four.json) give the upper bounds. The arguments below give the lower bounds and also exclude support at most 26 beyond the two ends of the table.

| Start $a$, inclusive | Minimum support |
|---|---:|
| −85 to −73 | 26 |
| −72 to −60 | 25 |
| −59 to 12 | 24 |
| 13 to 25 | 25 |
| 26 to 38 | 26 |

Negating every cell changes the first sum to $-47-a$ and preserves support. The only lower bounds needed beyond the universal bound are therefore for positive starts. No positivity is assumed for the entries of a competing array.

## Counting lines made from two visible cells

Call a cell occupied when its entry is nonzero. A singleton is a line with just one occupied cell. Call the occupied cell on a singleton **visible**. Other occupied cells are **hidden**. No cell lies on two singleton lines because their sums would coincide. Consequently the singleton count is the visible cell count and the values of visible cells are distinct members of the target interval.

There is at most one empty line. At least 47 lines contain an occupied cell, and at most $s$ of those lines are singletons. Counting incidences gives $3s\ge 2\cdot47-s$, so $s\ge24$.

For the rest of the proof assume $a>0$. There are no empty lines. Let $k,d,t,u$ count the lines with respectively one, two, three and four occupied cells. From their total 48 and incidence count $3s$ we obtain

$$
 k=96-3s+t+2u,\quad d=3s-48-2t-3u,\quad H=s-k=4s-96-t-2u.
$$

Here $H$ is the number of hidden cells. Form a graph on visible cells by drawing an edge for every two-cell line with both cells visible. Call these **pure edges**. Each visible cell has degree at most two, since one of its three lines is a singleton. At most $3H$ two-cell lines touch a hidden cell. Thus the number $m$ of pure edges satisfies

$$
 m\ge d-3H=240-9s+t+3u.
$$

When $t=u=0$, the excess over this bound is exactly the number of lines with two hidden cells. Each such line was subtracted twice.

Order the visible degrees nonincreasingly as $d_0,d_1,\ldots$. The sum of the $m$ edge sums counts each visible value once for every incident edge. It is at least $2ma+\sum_i i d_i$. Indeed, among distinct integer labels at least $a$, the least total pairs the largest degrees with the smallest available labels. Interchanging any out-of-order pair only decreases the weighted sum. In particular $\sum_i i d_i\ge m(m-1)$, since every degree is at most two. The same total is at most the sum of the largest $m$ targets. Hence

$$
 2ma + \sum_i i d_i \le ma + \frac{m(95-m)}2,
 \qquad
 2a\le 97-3m\quad(m>0).
$$

| Support | Lower bound on $m$ | First upper bound on $a$ |
|---:|---:|---:|
| 24 | 24 | 12 |
| 25 | 15 | 26 |
| 26 | 6 | 39 |

At $(s,a)=(25,26)$ or $(26,39)$, even one extra pure edge violates the last inequality. In either case $t=u=0$, there are exactly 15 or 6 pure edges respectively, and no line contains two hidden cells.

## One finite check for both endpoints

Run the following command from this directory.

```sh
python3 -B check_endpoints.py
```

This enumeration uses only occupancy. It never bounds a cell value or enumerates integer labels. It applies the first weighted inequality above to each possible mask. The remaining sections give an alternative proof for 25 and an independent smaller incidence check for 26.

1. Fix the first coordinate $x$. In a plane of $c$ occupied cells, each row and column has one or two. In either direction there are $8-c$ singletons. The two sets of singleton cells cannot intersect, so $2(8-c)\le c$ and $c\ge6$. Each plane has at most eight cells. After permuting planes the only size lists are $(6,6,6,7)$, $(6,6,6,8)$, and $(6,6,7,7)$.
2. Encode a plane by bit $4y+z$. Of all 65,536 masks, the row, column and singleton tests leave 576 planes of size six, 720 of size seven and 90 of size eight. The first plane can be reduced to 4458, 4668 or 4698 by applying the same row and column permutations globally. The checker forms all orbits explicitly. If the second and third planes both have size six, we may also put their masks in numerical order by swapping them.
3. For each first triple discard any column through all three planes already containing three cells. The fourth plane must fill empty columns and must avoid columns with two cells. It must also fill a column with one cell if that cell is already a singleton in its own plane. Every subset of the remaining optional positions is tried. Keep only admitted masks of the required size. Discard a fourth-plane singleton that is also alone along the first direction.
4. The checker reconstructs all 48 lines from each resulting mask and checks the incidence conditions again. With $m$ and the visible degrees read from those lines, compute the integer upper bound
   $$
   a\le\left\lfloor\frac{m(95-m)/2-\sum_i i d_i}{m}\right\rfloor.
   $$

| Support | Masks after the stated reductions | Largest upper bound |
|---:|---:|---:|
| 25 | 1,970 | 25 |
| 26 | 60,045 | 38 |

The counts are for the indicated reductions. Some equivalent masks still occur. This does not change the maximum. In particular support 25 cannot attain start 26, and support 26 cannot attain start 39.

## Direct proof for support 25 at start 26

Here there are 21 visible and four hidden cells. All inequalities for the 15 pure edges are equalities. The degree sum 30 must be concentrated on the first 15 visible cells, each with degree two. Every such cell lies on a singleton and two pure edges, exhausting its lines. The other six visible cells each lie on a singleton and two lines leading to hidden cells. Each hidden cell has three such lines, one per direction.

Make a multigraph on the four hidden cells. Each of the six remaining visible cells joins its two hidden neighbors. Its two incident lines have different directions, so the two hidden neighbors are distinct and differ in exactly two coordinates. The joining cell is one of the two other corners of the corresponding rectangle. Thus this is a loopless cubic multigraph, with edge multiplicity at most two.

**No parallel edges.** The graph is the complete graph on four vertices. Each hidden pair agrees in exactly one coordinate. For each coordinate the equality relation on four vertices accounts for 0, 1, 2, 3 or 6 pairs. Its pairs form a union of cliques. If one coordinate accounts for three pairs, these form a triangle. The three remaining pairs form a star and each of the other two coordinates can cover at most one of them, a contradiction. If one coordinate accounts for six pairs, all hidden cells are in a common plane. Every rectangle joining them lies in that plane, so the hidden cells cannot use all three directions. The remaining possibility is two pairs per coordinate, each a perfect matching. Then all hidden cells and all their joining corners lie in a single $2\times2\times2$ subbox. Ten distinct cells cannot fit in eight positions.

**Parallel edges.** The two possible corners joining a fixed pair are both used. Each endpoint uses the two directions in which the pair differs. Its remaining edge must leave along the coordinate in which the pair agrees. The two remaining stubs cannot meet each other, since a third parallel edge is impossible. They must lead to different other vertices, since otherwise the last vertex could not reach degree three. The two other vertices consequently form another parallel pair, with a matching between the pairs.

The two pairs must agree in different coordinates. Indeed each matching edge uses the unused direction of its endpoint at each end, and those directions are different. Rename the coordinates so that the first pair agrees in $x$ and the second in $y$. Each matching edge is then contained in a plane of constant $z$. The pairs differ in $z$ internally. After relabeling, the hidden cells are

$$
 (x_0,y_1,z_0),\quad(x_0,y_2,z_1),\quad
 (x_1,y_0,z_0),\quad(x_2,y_0,z_1).
$$

The three $x$ symbols are distinct. The second parallel pair differs in $x$, and each matching edge changes $x$. Likewise the three $y$ symbols are distinct. In plane $z_0$ the two hidden cells and the three intervening visible cells have planar coordinates

$$
 (x_0,y_1),\ (x_1,y_0),\ (x_0,y_2),\ (x_2,y_0),\ (x_1,y_1).
$$

They use exactly three rows and three columns. Plane $z_1$ has the same property by interchanging subscripts 1 and 2. Either plane would need a sixth cell to cover its missing row and column. If that were the only added cell, it would be a singleton along both directions. Hence both planes require at least seven cells. The other two require at least six each. This contradicts $s=25$.

## Shorter independent check for support 26 at start 39

Here there are 18 visible and eight hidden cells. The six pure edges have weighted index sum at most $267-6\cdot39=33$. If four or more visible vertices had degree one, the least possible weighted index sum would be $2(0+1+2+3)+4+5+6+7=34$. The number of degree-one vertices is even. Thus there are zero or two.

Each direction has ten two-cell lines because 26 incidences are distributed over 16 lines. Eight of these lines contain a hidden cell, so exactly two pure edges lie in each direction. In a coordinate plane containing $c$ occupied cells and $h$ hidden cells, each in-plane direction contains $c-4-h$ pure edges. This number is equal in the two directions.

After dropping vertices of degree zero, the pure graph consists of cycles and at most one path. Every cycle has length at least four. A triangle would have to lie in a single coordinate line. A five-cycle cannot occur, since each varying direction must occur at least twice and a cyclic word of length five with only two directions cannot alternate. Consecutive edges cannot use the same direction. A four-cycle uses two directions twice each, which would leave a path of length two using the same direction twice. Thus the only possibilities are a six-cycle and a path of six edges.

In either traversal the two occurrences of a given direction have an even number of intervening edges. Those intervening edges are precisely the in-plane edges at the intermediate level of that coordinate, and plane counts are equal in the other two directions. The paired positions have opposite parity and cannot be adjacent. Position 3 must pair with 6, position 5 with 2, and position 1 with 4. Rename the directions to obtain $XYZXYZ$.

The cycle therefore occupies six corners of a two-by-two-by-two box with opposite corners removed. For the path, the first and last $y$ levels must agree. Otherwise the initial $y$ plane would have just one in-plane edge. Both $x$ and $z$ must change from their initial to different final levels. Otherwise the endpoints coincide or share a line, closing the path. Up to relabeling its vertices in order are

$$
 000,\ 100,\ 110,\ 111,\ 211,\ 201,\ 202.
$$

The following command checks both reduced shapes.

```sh
python3 -B exclude39.py
```

Every line outside the six pure edges has exactly one visible cell. Starting with the displayed path or the canonical cycle, choose the first uncovered line and try every cell on it whose three lines remain uncovered. Continue until all 48 lines are covered. This gives two visible layouts for the path and eight for the cycle.

For each layout, every hidden cell must cover three lines each containing one visible cell. Each visible cell needs exactly two neighbors in total, so the number of hidden neighbors still required is two minus its pure degree. The checker takes the first visible cell with remaining demand and tries every possible set of neighbors satisfying its demand. It forbids using a line twice and rejects any cell receiving too many neighbors. No layout admits a completion. This second check uses neither the plane enumeration nor the witness files.
