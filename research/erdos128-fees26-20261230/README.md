# Simultaneous intersection bounds for Erdős 128 at order 26

Requiring the seven supports to satisfy the intersection bounds together eliminates **174,198 of the 1,552,920 profiles** left by the [joint load calculation](https://github.com/Digital-ZEL/open-math-agents/blob/4f2f70c754ab3ccd52d70b9eed96f7bb4af03b14/research/erdos128-joint26-20261230/README.md). Every one of the 2,572 cores still has a surviving profile.

| Core edges | Profiles before | Excluded | Profiles left |
|---:|---:|---:|---:|
| 8 | 343,248 | 60,372 | 282,876 |
| 9 | 483,549 | 62,547 | 421,002 |
| 10 | 462,136 | 38,007 | 424,129 |
| 11 | 263,987 | 13,272 | 250,715 |
| Total | 1,552,920 | 174,198 | 1,378,722 |

These counts are conditional on the earlier reductions and enumeration. Neither order 26 nor [the full problem](https://www.erdosproblems.com/128) is settled here.

## Which sets are being tested?

Assume a maximal triangle-free graph on 26 vertices has at least 14 edges on every 13 vertices. Use the earlier choice of adjacent degree-eight vertices x and y. The residual outside the closed neighborhood of x has 39 edges. It consists of the ten-vertex core Z outside both open neighborhoods and the independent set A of seven neighbors of y other than x. Write T for this residual graph.

Each member of A has an independent support in Z. A profile specifies how often each vertex of Z occurs among the seven supports. Keep the earlier restrictions, including repeated supports where allowed. We ask whether **one assignment** realizes the loads and passes all the following tests.

Take U in Z of size s spanning c edges. Let h be 0 or 1 and set k = 12−s−h. When 1 ≤ k ≤ 7, order the seven intersection sizes with U as d₁ ≤ ⋯ ≤ d₇. We need

    c + d₁ + ⋯ + dₖ + h(k+1) ≥ 14.

Indeed, use x, include y exactly when h = 1, and take U and the k cheapest members of A. The last term counts xy and the edges from y to the selected members. For fixed U and h these choices minimize the edge count. This covers all 13-sets containing x inside T together with x and y.

## Equivalent deletion test

Let L(D) count edges of T meeting D, once per edge. With x and twelve vertices of T, we delete five vertices D from T. The induced edge count is 39−L(D). With x, y and eleven vertices of T, we delete six vertices D and gain the edge xy and the edges from y to the surviving members of A. The two bounds are therefore

    L(D) ≤ 25                 for |D| = 5,
    L(D) + |D ∩ A| ≤ 33      for |D| = 6.

For a fixed assignment these inequalities are equivalent to the intersection tests above. This gives two ways to check the same requirement.

## Example of a failed assignment

Number Z from 0 to 9. Take edges (0,1), (1,2), (0,3), (2,3), (0,4), (2,4), (0,5), (0,6). Consider these seven independent supports, with one repeated.

    {0,2,7,8,9}  {1,3,4,5,6}  {2,5,6,7,8}  {2,6,7,8}
    {3,4,6,9}    {3,4,6,9}    {4,7,8,9}

They realize loads (1,1,3,3,4,2,5,4,4,4). On U = {0,1,2,5,7,8,9} there are three core edges. The sorted intersections are 1,1,2,3,3,4,5. Taking x and the five cheapest members gives only 3+1+1+2+3+3 = 13 edges on 13 vertices.

This example rejects a single assignment. To reject its profile requires checking every alternative. The search also excluded this profile.

## Verification and limits

The first search extended seven support prefixes by rows, enforcing the prescribed loads and identifying permutations of columns with identical prefixes. It checked completed assignments by the deletion bounds. Every profile reaching an initial search cutoff was searched again until decided.

The second calculation verified an explicit assignment for each survivor by counting intersections. For every exclusion it searched the earlier single-support family again, splitting groups of equal prefixes by the number taking the next row, without the earlier interval pruning. It tested actual intersection sizes at each completed assignment. Both calculations agreed for every input. They share the prior profile list and assumptions. The enumeration has no end-to-end formal verification.

What remains is to fit the opposite side of the marked edge and enforce the other 13-set constraints. Passing the tests here does not certify a graph completion.
