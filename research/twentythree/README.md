# Minimum support on side 23

Let the axis-parallel line sums of a signed integer cube be the 1587 consecutive integers beginning at a. This is the prescribed-interval variant of MathOverflow 162476. Negating the entries reflects the start to −1586 − a. Put t = max(a, −1586 − a).

| Reflected start t | Minimum nonzero cells |
|---|---|
| −793 through 0 | 793 |
| 1 through 403 | 794 |
| 404 | 795 |
| 405 and above | 882 − max(0, floor((3184 − 2t)/27)) |

For example, 1281 needs 859 cells. At 1282 the minimum increases to 860. At 1579 it reaches 882 permanently.

## Proof and scope

The [general argument](../nineteen/PROOF.md) and [Lean lower bound](../nineteen/SharpFloor.lean) apply with N = 1587, H = 794, M = 882 and B = 3184. When t is positive the ordinary lower bound is max(H, M − max(0, floor((B − 2t)/27))). At t = 404, equality in the ordinary counting argument would force three distinct common neighbors for two noncollinear cells. The odd-side correction rules this out because 4t = N + 29. When t is nonpositive, the interval contains zero and the lower bound is floor(N/2).

For t ≥ 1579 the [uniform construction](../uniform-starts/) gives at most 882 cells, matching the bound. For each remaining t the file side23.json supplies an array attaining the lower bound. Row [t, entries] lists [529x + 23y + z, value] pairs with zero-based coordinates, with every unlisted entry zero. The verification below is a finite constructive proof. The arrays for side 23 have been checked by direct enumeration without an all-start Lean theorem.

The search used three groups of six coordinates and a shared set of five. A Latin square of order three assigns the third group to the first two. The three diagonal blocks use an order-11 cube and two order-11 blocks with a common order-five hole. This keeps their lines disjoint. A full block with that hole has 288 lines and can carry 144 cycle vertices. Exchanging parts of parallel slices joins cycles. The individual arrays can be checked without reproducing the search.

## Reproduction

Run these commands from this directory with Python 3 and its standard library.

```sh
python3 verify23.py
python3 verify23.py 1281 > reproduced.json
cmp reproduced.json Cube-23-1281.json
python3 verify23.py -2867 > reflected.json
```

The first command expands all 2372 rows and both signs, checking support, distinct coordinates and the sorted line sums in all three directions. It rejects a changed start and an altered cell for every signed example. Both signs at the center yield the same interval. The one-array commands return pairs of coordinates and signed values suitable for a cube-support witness.
