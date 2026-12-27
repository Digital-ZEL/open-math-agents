"""Finish the order-four support-26 obstruction at start 39.

Read order-four.md for the reduction to two possible graphs. This script
works only with incidences of occupied cells and lines, never their values.
"""
from itertools import product, combinations
from collections import Counter

POINTS = list(product(range(4), repeat=3))
LINES = {p: frozenset((d, *p[:d], *p[d+1:]) for d in range(3)) for p in POINTS}
ALL = frozenset().union(*LINES.values())
PATH = [(0,0,0), (1,0,0), (1,1,0), (1,1,1), (2,1,1), (2,0,1), (2,0,2)]
CYCLE = PATH[1:-1] + [(2,0,0)]


def complete_visible(visible, free):
    """Every uncovered line needs exactly one visible cell."""
    if not free:
        yield visible
        return
    line = min(free)
    for p in POINTS:
        if line in LINES[p] and LINES[p] <= free:
            yield from complete_visible(visible + [p], free - LINES[p])


def hidden_choices(visible):
    """Each hidden cell touches three different visible cells.

    No two hidden cells can occupy a common line. Each visible cell must
    have exactly two neighbors in total. We try all remaining neighbors of
    the first unsatisfied visible cell at once.
    """
    counts = Counter(l for p in visible for l in LINES[p])
    if len(visible) != 18 or Counter(counts.values()) != {1: 42, 2: 6}:
        raise AssertionError("visible shape violates the reduction")
    owner = {l: p for p in visible for l in LINES[p] if counts[l] == 1}
    need = {p: 2 - sum(counts[l] == 2 for l in LINES[p]) for p in visible}
    candidates = [q for q in POINTS if q not in visible and LINES[q] <= owner.keys()]

    def extend(remaining, available, chosen):
        if any(k < 0 for k in remaining.values()):
            return
        first = next((p for p in visible if remaining[p]), None)
        if first is None:
            yield chosen
            return
        adjacent = [q for q in available if LINES[q] & LINES[first]]
        for batch in combinations(adjacent, remaining[first]):
            used = frozenset().union(*(LINES[q] for q in batch))
            if len(used) != 3 * len(batch):
                continue
            updated = remaining.copy()
            for l in used:
                updated[owner[l]] -= 1
            further = [q for q in available if not LINES[q] & used]
            yield from extend(updated, further, chosen + batch)

    yield from extend(need, candidates, ())


def main():
    for name, fixed, expected in [("cycle", CYCLE, 8), ("path", PATH, 2)]:
        remaining = ALL - frozenset().union(*(LINES[p] for p in fixed))
        count = 0
        for visible in complete_visible(fixed, remaining):
            count += 1
            for hidden in hidden_choices(visible):
                raise AssertionError((name, visible, hidden))
        if count != expected:
            raise AssertionError((name, count, expected))
        print(f"{name}: {count} visible layouts, zero hidden completions")


if __name__ == "__main__":
    main()
