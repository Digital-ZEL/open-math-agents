"""Enumerate coarse necessary integer rows for |C'|=6 with one a=1 vertex.

The hand proof derives incompatible bounds without graph enumeration.
This script checks that the listed arithmetic and degree constraints
also leave no integer row; it is not a formal proof of the graph case.
"""

rows = []
for mu_x in (0, 1):
    for delta_x in range(3 + mu_x):
        for f in range(17):
            for g in range(17):
                if mu_x and g:
                    continue
                for w in range(7):
                    for t in range(7 - w):
                        if t + g > delta_x:
                            continue
                        for v in range(7 - w - t):
                            u = 6 - v - t - w
                            l = 2 + w + g + 2 * f
                            r = 7 - w - 2 * g - 3 * f
                            if l < 6 or r < 0:
                                continue
                            for q in range(l + 1):
                                y2 = l - q
                                r_mu = 7 - mu_x - v - w - 2 * g - 3 * f + q
                                if not (0 <= r_mu <= r and y2 + mu_x <= 9):
                                    continue
                                for b in (0, 1):
                                    if delta_x + b > 3:
                                        continue
                                    tight_x = int(delta_x == 2 + mu_x)
                                    if tight_x + b > 2:
                                        continue
                                    for t0 in range(min(q, 2 - tight_x - b) + 1):
                                        left = 3 * w + 6 * g + 10 * f + v
                                        right = 3 - mu_x + t + 2 * q + t0 + (delta_x if mu_x == 0 else 0)
                                        if left > right:
                                            continue
                                        assert 1 + l + r + u + v + t + w + g + f == 16
                                        assert 1 + 2 * l + 3 * r + 4 * (u + v + t + g) + 5 * (w + f) == 50
                                        assert mu_x + y2 + r_mu + v + g + f == 9
                                        rows.append((mu_x, delta_x, f, g, w, t, v, q, b, t0))

assert rows == [], rows[:10]
print("no necessary integer row survives")
