#!/usr/bin/env python3
"""Find sparse integer cubes with 12 consecutive line sums. Run with Python 3.

The tuple order is 000, 001, 010, 011, 100, 101, 110, 111. A line is
an edge of this cube. Its two endpoint values add to the line sum.

Three zeros are impossible. Two zeros at Hamming distance two would give
equal sums at a common neighbor. Among three zeros, two have the same
parity, hence distance two. For six nonzero entries we may therefore fix
the two zeros at 000 and either 111 or 001, by flipping and permuting axes.

Why the search fails at 3:
    Adjacent zeros would give sum 0, so the zeros must be opposite.
    Each other vertex touches exactly one zero. Its label is therefore
    one of six distinct sums from 3 to 14. Their total is 34, since the
    twelve sums count each vertex three times. The minimum is 33, hence
    the labels are exactly 3, 4, 5, 6, 7, 9. The two remaining edges at
    label 5 must produce 8 = 3 + 5 and 14 = 5 + 9, the only possible
    pairs for these sums. This leaves only 3 + 9 for 12, a triangle.
    Every edge flips parity, so no triangle exists. At larger starts a,
    the minimum 6*a + 15 already exceeds the required total 4*a + 22.

Negating all entries reflects the start a to -11-a.
"""
from itertools import product

CELLS = range(8)
ADJ = {i: tuple(i ^ mask for mask in (1, 2, 4)) for i in CELLS}


def sums(cube):
    """Recompute all line sums from coordinates, independently of ADJ."""
    out = []
    for x, y in product(range(2), repeat=2):
        out.append(sum(cube[4*z + 2*x + y] for z in range(2)))
        out.append(sum(cube[4*x + 2*z + y] for z in range(2)))
        out.append(sum(cube[4*x + 2*y + z] for z in range(2)))
    return sorted(out)


def valid(a, cube):
    return (len(cube) == 8 and all(type(x) is int for x in cube)
            and cube.count(0) == 2 and sums(cube) == list(range(a, a + 12)))


def search(a, second):
    """Fix the two zero cells and extend an assignment one vertex at a time."""
    if second not in (1, 7):
        raise ValueError("the second zero must represent distance 1 or 3")
    target = set(range(a, a + 12))
    cells = {0: 0, second: 0}
    if second == 1:
        if 0 not in target:
            return None
        target.remove(0)

    def extend(left):
        if len(cells) == 8:
            return tuple(cells[i] for i in CELLS)
        # Connectedness guarantees an assigned neighbor. Choose as many
        # as possible, so new constraints are tested immediately.
        v = max((i for i in CELLS if i not in cells),
                key=lambda i: sum(u in cells for u in ADJ[i]))
        incident = [cells[u] for u in ADJ[v] if u in cells]
        # In every completion, the edge to the first assigned neighbor
        # has an unused target sum. This exhausts even unbounded labels.
        for edge in sorted(left):
            value = edge - incident[0]
            if value == 0:
                continue
            new = {value + n for n in incident}
            if len(new) != len(incident) or not new <= left:
                continue
            cells[v] = value
            result = extend(left - new)
            del cells[v]
            if result is not None:
                return result
        return None

    return extend(target)


def witnesses():
    """Return all requested starts and reflections, with None for no solution."""
    out = {}
    for a in range(-5, 4):
        witness = search(a, 7) or search(a, 1)
        if (witness is None) != (a == 3):
            raise AssertionError(f"unexpected existence result at {a}")
        out[a] = witness
        out[-11 - a] = None if witness is None else tuple(-x for x in witness)
    return out


def verify(out):
    if set(out) != set(range(-14, 4)):
        raise AssertionError("incomplete coverage")
    for a, cube in out.items():
        if cube is None:
            if a not in (-14, 3):
                raise AssertionError(f"missing witness at {a}")
        elif not valid(a, cube):
            raise AssertionError(f"invalid witness at {a}")
    # Preserve support, change one nonzero entry, and retest all sums.
    wrong = list(out[1])
    i = next(i for i in CELLS if wrong[i] > 0)
    wrong[i] += 1
    if wrong.count(0) != 2 or valid(1, wrong):
        raise AssertionError("corruption test failed")


if __name__ == "__main__":
    results = witnesses()
    verify(results)
    for a in sorted(results):
        print(f"{a:3d}", results[a] or "no six-nonzero cube")
    print("Direct checks passed for all witnesses. Corruption rejected.")
