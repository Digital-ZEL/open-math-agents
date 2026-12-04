"""Audit necessary integer rows in the 78-edge p=5, |M|=1, |C'|=5 paper case.

This checks the count algebra only; it is not graph enumeration or a formal proof.
"""

rows = []
for f in range(17):
    for w in range(6):
        for v in range(6 - w):
            u = 5 - v - w
            l = 3 + w + 2 * f
            r = 8 - w - 3 * f
            for q in range(1, 5):
                y = l - q
                r_mu = 6 - v - w - 3 * f + q
                if not (l >= 7 and r >= 0 and 0 <= y <= 9):
                    continue
                if not (0 <= r_mu <= r):
                    continue
                if 3 * w + 10 * f + v - 3 * q > 6:
                    continue
                assert u + v + w == 5
                assert l + r + u + v + w + f == 16
                assert 2 * l + 3 * r + 4 * (u + v) + 5 * (w + f) == 50
                assert y + v + f + r_mu == 9
                rows.append((f, u, v, w, q, l, y, r, r_mu))

assert rows == [
    (0, 1, 0, 4, 2, 7, 5, 4, 4),
    (0, 0, 1, 4, 3, 7, 4, 4, 4),
    (1, 1, 2, 2, 4, 7, 3, 3, 3),
]
assert all(r_mu == r and 3 * q < 19 for _, _, _, _, q, _, _, r, r_mu in rows)
for row in rows:
    print(row)
