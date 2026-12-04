"""Audit necessary integer rows for |C'|=6 with every low vertex at a=2.

This enumerates the paper inequalities, not graphs or colorings.
"""

rows = []
for f in range(17):
    for w in range(7):
        for v in range(7 - w):
            u = 6 - v - w
            l = 4 + w + 2 * f
            r = 6 - w - 3 * f
            for q in range(1, 6):
                y = l - q
                r_mu = 5 - v - w - 3 * f + q
                if not (l >= 7 and r >= 0 and 0 <= y <= 9):
                    continue
                if not (0 <= r_mu <= r):
                    continue
                if 3 * w + 10 * f + v > 3 * q:
                    continue
                assert u + v + w == 6
                assert l + r + u + v + w + f == 16
                assert 2 * l + 3 * r + 4 * (u + v) + 5 * (w + f) == 50
                assert y + v + f + r_mu == 9
                rows.append((f, u, v, w, q, l, y, r, r_mu))

assert rows == [(0, 0, 3, 3, 4, 7, 3, 3, 3)]
assert all(r_mu == r and 3 * q < 19 for _, _, _, _, q, _, _, r, r_mu in rows)
for row in rows:
    print(row)
