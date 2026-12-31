"""Extend a fixed seed into two independent parts with known total contact count."""

from fractions import Fraction


def bipartite_extension(parts, take, inside, contacts, budget, fees=None):
    """Return an upper bound uniform over bipartite pools with the given parts.

    Count the edges from the seed to the pool as contacts. Optional fees list
    these counts separately at each pool vertex. No knowledge of the cross
    edges is required. In the worst case all cross edges are present.
    """
    if (type(parts) is not list or len(parts) != 2
            or any(type(n) is not int or n <= 0 for n in parts)):
        raise ValueError("parts must be two positive integers")
    p, q = parts
    if (any(type(x) is not int or x < 0 for x in (take, inside, contacts, budget))
            or take > p + q):
        raise ValueError("expected nonnegative integer counts and enough vertices")
    lo, hi = max(0, take - q), min(p, take)
    mean = Fraction(take * p, p + q)
    upper_mass = Fraction(0) if hi == lo else (mean - lo) / (hi - lo)
    mixture = [(lo, 1 - upper_mass), (hi, upper_mass)]
    expected = inside + Fraction(take * contacts, p + q)
    expected += sum(mass * i * (take - i) for i, mass in mixture)
    average_bound = int(expected)
    bound, chosen = average_bound, None
    if fees is not None:
        if (type(fees) is not list or len(fees) != 2
                or any(type(row) is not list or len(row) != n
                       for row, n in zip(fees, parts))
                or any(type(x) is not int or x < 0 for row in fees for x in row)
                or sum(map(sum, fees)) != contacts):
            raise ValueError("fees must match the part sizes and contact total")
        order = [sorted(range(len(row)), key=row.__getitem__) for row in fees]
        prefix = []
        for row, labels in zip(fees, order):
            sums = [0]
            for vertex in labels:
                sums.append(sums[-1] + row[vertex])
            prefix.append(sums)
        bound, i = min(
            (inside + prefix[0][a] + prefix[1][take - a] + a * (take - a), a)
            for a in range(lo, hi + 1)
        )
        if bound > average_bound:
            raise ArithmeticError("endpoint mixture failed")
        chosen = [order[0][:i], order[1][:take - i]]
    return dict(
        status="guaranteed" if bound <= budget else "inconclusive",
        upper_bound=bound, budget=budget, chosen=chosen,
        average_bound=average_bound,
        expected_upper=[expected.numerator, expected.denominator],
        mixture=[dict(counts=[i, take - i], probability=[mass.numerator, mass.denominator])
                 for i, mass in mixture if mass],
        scope="Assumes two independent parts and the stated seed counts. Chosen labels "
              "are zero-based within each part. A missed bound does not exclude an extension.",
    )
