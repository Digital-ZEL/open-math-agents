# At most eight light rows at 114 edges

Let G be maximal triangle-free of order 28 with maximum degree nine, 114 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x for which the eighteen vertices T outside its closed neighborhood span 40 edges. Write w for a vertex's number of neighbors among the nine neighbors of x (owners). Then **at most eight rows in T have weight less than four**.

This necessary condition leaves the 114-edge case open. It does not require a prescribed edge count among the nonlight rows.

## Counting incidences

Weights are positive by maximality, with sum 114−9−40 = 65. By the [preceding reduction](ten114.md), the deficit D, the sum of positive shortfalls from four, is at most ten. Excess above four is D−7. Thus nine or more light rows give just three possibilities.

| Light weights | Above four |
|---|---|
| Nine threes | 6 or 55 |
| One two and eight threes | 7, 56 or 555 |
| Ten threes | 7, 56 or 555 |

Fill unused places with fours. Each owner has a column of m ≤ 8 neighbors in T. These are independent. Let a count light rows in that column. Any five entries sum to at least 16 by adjoining all nine owners, so a ≤ 4. Any six entries sum to at least 22 by adjoining the other eight owners, since six incidences are lost.

If there are at most two heavy rows (weight above four), then m+a ≤ 10. Indeed, a violation requires either m = 8 and a ≥ 3 or m = 7 and a = 4. In the former case the cheapest six sum to at most 3·3 + 3·4 = 21. In the latter the two cheapest nonlight entries sum to at most nine (there is a four and at most one entry exceeds five), so the cheapest six sum to at most 4·3 + 4 + 5 = 21, also covering fewer heavy rows. Summing m+a gives at most 90, whereas the three lines require 65 plus 27, 26 or 30 respectively.

For ten threes and three fives there are only five fours. Let t count fives in a column. Then **2(m+a) ≤ 19+t**. Indeed m+a = 12 would require four threes and four other entries, with at least one four, violating the six-entry test. At 11, either four threes in seven entries or three threes in eight entries require all three fives by the same test. At 10 a five is necessary since two threes and six fours are unavailable, and three or four threes with only fours in a column of length seven or six violate the test. Smaller sums are immediate. Summing gives 190 ≤ 171+15, impossible.

## The last list

For one two, eight threes, six fours and three fives enumerate column types by multiplicity in that order. Their total vector is (2,24,24,15). For a column of length at least seven, subtract one at entries shared with another column. Its cheapest seven adjusted entries must sum to at least 23. Indeed these seven rows and the seven owners other than the two selected span at least sixteen edges, losing one additional incidence per row for the first owner.

The following exhaustive check generates nonincreasing column lengths with a fixed tie order, allowing repeats. It tests each pair of large columns using the minimum intersection forced separately by each weight and the maximum allowed by either column. The recursion discards only impossible residual counts and totals too large for the remaining lengths.

Of 300 type multisets, 299 fail a pair test. The remaining one includes four columns each of type 33444445. Each pair shares at most four rows by the adjusted test. Their twenty incidences on six fours force at least 24 pair intersections by balancing the multiplicities as 4,4,3,3,3,3. Moving one incidence from a larger count to a count at least two smaller decreases the sum of binomial pair counts. The four incidences on three fives force at least one more intersection, exceeding 6·4. This excludes the final list.

Run with Python 3.10 or later, assertions enabled. Expected counts are 299 and 1.

```python
from itertools import combinations, product
from collections import Counter
from functools import cache

# In order of weights 2, 3, 4, 5
n = (1, 8, 6, 3)
def entries(c):
    return [w for w,k in enumerate(c,2) for _ in range(k)]
def valid(c):
    a = entries(c)
    return len(a)<=8 and all(len(a)<j or sum(a[:j])>=b
                             for j,b in [(5,16),(6,22)])
types = sorted((c for c in product(*(range(k+1) for k in n)) if valid(c)),
               key=sum, reverse=True)
@cache
def cap(c):
    # Enumerate every subset that a second column could share.
    a = entries(c)
    return max(sum(bits) for bits in product((0,1), repeat=len(a))
               if sum(sorted(w-b for w,b in zip(a,bits))[:7])>=23)
def pair_bad(c,d):
    forced = sum(max(0,x+y-k) for x,y,k in zip(c,d,n))
    return forced>min(cap(c),cap(d))
def generate(r,start,left):
    if not r:
        if not any(left):
            yield ()
        return
    for i in range(start,len(types)):
        c = types[i]
        if r*sum(c)<sum(left):
            break
        rem = tuple(x-y for x,y in zip(left,c))
        if all(0<=x<=(r-1)*k for x,k in zip(rem,n)):
            for tail in generate(r-1,i,rem):
                yield (c,)+tail
def check():
    counts = Counter()
    for row in generate(9,0,(2,24,24,15)):
        large = [c for c in row if sum(c)>=7]
        if any(pair_bad(c,d) for c,d in combinations(large,2)):
            counts['pair']+=1
        else:
            assert Counter(row)==Counter({(1,3,0,1):2,(0,4,0,3):1,
                                         (0,3,2,3):2,(0,2,5,1):4})
            assert cap((0,2,5,1))==4
            counts['four']+=1
    print(counts)
check()
```
