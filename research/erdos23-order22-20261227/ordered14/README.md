# Erdős #23 at order 22 · Bounds from the order of the rows

[OrderedCases.exclusions](OrderedCases.lean) excludes 176 distinct depth-12 prefixes from order-14 peaks in the degree and volume range under study. **The full order-22 problem remains open.** These are children of retained depth-11 roots. Do not add them to the count of 1,752 excluded roots.

## Why the row comparison works

Suppose a future vertex has a larger row than an earlier vertex when both rows are restricted to positions before the earlier diagonal. Swapping these two vertices leaves every preceding row unchanged and increases the first differing entry. That contradicts maximality of the canonical labeling. [OrderedBound.compareRow](OrderedBound.lean) proves the comparison. It applies even when the two rows begin with the same nonzero pattern.

Every later neighborhood must therefore be independent, use available columns, and pass every earlier row comparison. If the largest such neighborhood has size b, at most tb edges can cross from t later vertices. [OrderedMeet](OrderedMeet.lean) handles the equality case. If every pair of largest neighborhoods intersects, achieving tb forces an edgeless tail, since an edge between two vertices sharing a neighbor creates a triangle.

## Scope of the computation

The independent scans used the supplied order-14 children after filtering to the Laurel roots. Of 1,162,688 children, 382,925 have fewer than 18 visible edges. For those, we tried both possibilities for the edge between the final two vertices. If it exists, the two visible neighborhoods must be disjoint and each loses one degree slot. Otherwise they may share a column only if it has room for two edges. No test of the equivalence of an external inventory with the Lean enumeration is implied.

| Test | Depth-12 masks |
|---|---:|
| Independent neighborhoods and degree limits | 1,839 |
| Same conditions plus earlier row comparisons | 2,015 |
| Difference selected for Lean | 176 |

Of the difference, 58 fail the capacity bound, 115 more fail the intersection test and three need a direct two-step check. The Lean modules use direct checks for four of the intersection candidates as well. Each direct check tests its swaps against the actual graph. These 176 masks are distinct within this package. The difference concerns these two scans only.

## Reproduction

Use Lean 4.33.1 with the earlier packages on LEAN_PATH, including OpenScreen, DeepRows, DuoSeven and HazelJoint. Run from a clean extraction.

    bash replay.sh
    python3 -B erdos23_ordered.py 23071945306379650123
    python3 -B erdos23_ordered.py 70510205502539

The first routes to OrderedBound. The second remains unresolved. The helper assigns no proof credit. The three Math Harness reviews are relative to installed imports.

To repeat the external comparison with the after-14.txt inventory in the Laurel research bundle and the earlier kept12-14.actual file, run the following commands. The Python audit checks both input hashes and recomputes all four lists independently.

    python3 -B audit_order.py after-14.txt kept12-14.actual
    for f in pairs ordered capacity meet; do
      g++ -std=c++17 -O3 "$f.cpp" -o "$f"
      "./$f" kept12-14.actual after-14.txt > "$f.out"
    done
    cmp pairs.out rejected
    cmp ordered.out ordered.txt
    cmp capacity.out capacity.txt
    cmp meet.out meet.txt
