"""Necessary low-side mass audit for the 78-edge p=5, |M|=1, |C'|=6 case.

Enumerates only potential, tightness, and the split-cut consequence (star)
from the companion paper note. It does not enumerate graphs.
"""

types = []
for a, mu in ((1, 0), (2, 0), (1, 1)):
    for delta in range(a + mu + 2):
        mass = (3 - a) * (6 - a - mu - delta)
        assert mass > 0
        tight = int(delta == a + mu + 1)
        types.append((a, mu, delta, mass, tight))


def count_rows(b):
    rows = 0
    max_a1 = 0

    def visit(index, remaining, tight, tight_y1, a1_count, left, right):
        nonlocal rows, max_a1
        if index == len(types):
            if left <= 1 + right:
                rows += 1
                max_a1 = max(max_a1, a1_count)
            return

        a, mu, delta, mass, is_tight = types[index]
        for multiplicity in range(remaining // mass + 1):
            next_tight = tight + multiplicity * is_tight
            next_tight_y1 = tight_y1 + multiplicity * is_tight * mu
            if next_tight + b > 2 or next_tight_y1 + b > 1:
                continue
            visit(
                index + 1,
                remaining - multiplicity * mass,
                next_tight,
                next_tight_y1,
                a1_count + multiplicity * (a == 1),
                left + multiplicity * (mass + delta if mu else 0),
                right + multiplicity * (2 * delta - mass if not mu else 0),
            )

    visit(0, 9 + b, 0, 0, 0, 0, 0)
    return rows, max_a1


for flag in (0, 1):
    rows, maximum = count_rows(flag)
    assert rows > 0 and maximum <= 1
    print(f"b={flag}: necessary low-side rows={rows}, max a=1 vertices={maximum}")
