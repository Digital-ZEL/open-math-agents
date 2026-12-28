"""Exact per-record check for the two order-22 residual weighted cut tests."""

EXAMPLE = {
    "graph6": "M???C@_eGnA{]OXs?",
    "cuts": [[15360, 9], [254, 1], [8600, 1], [3718, 5], [504, 1],
             [750, 6], [12672, 9], [4584, 2]],
}


def decode(graph6):
    if not isinstance(graph6, str) or not graph6 or graph6[0] not in "LM":
        raise ValueError("expected one headerless graph6 record of order 13 or 14")
    n = ord(graph6[0]) - 63
    num = n * (n - 1) // 2
    if len(graph6) != 1 + (num + 5) // 6 or any(not 63 <= ord(c) <= 126 for c in graph6):
        raise ValueError("invalid graph6 byte or record length")
    data = "".join(format(ord(c) - 63, "06b") for c in graph6[1:])
    if "1" in data[num:]:
        raise ValueError("nonzero graph6 padding")
    rows = [0] * n
    edges = []
    for j in range(n):
        for i in range(j):
            if data[j*(j-1)//2+i] == "1":
                rows[i] |= 1 << j
                rows[j] |= 1 << i
                edges.append((1 << j) | (1 << i))
    if any(rows[i] & rows[j] for i in range(n) for j in range(i) if rows[i] >> j & 1):
        raise ValueError("the base must be triangle-free")
    return rows, edges


def maximal(rows):
    # Generate independent sets in increasing order of their vertices. A set
    # is maximal precisely when it and its open neighborhood cover the base.
    full = (1 << len(rows)) - 1

    def walk(chosen, available, dominated):
        if dominated == full:
            yield chosen
            return
        while available:
            bit = available & -available
            available ^= bit
            adj = rows[bit.bit_length() - 1]
            yield from walk(chosen | bit, available & ~adj, dominated | bit | adj)
    yield from walk(0, full, 0)


def weighted_cut(graph6, cuts):
    rows, edges = decode(graph6)
    n = len(rows)
    a = 21 - n
    if not isinstance(cuts, list) or not cuts:
        raise ValueError("cuts must be a nonempty list of [mask, weight] pairs")
    terms = {}
    for term in cuts:
        if not isinstance(term, list) or len(term) != 2 or any(type(x) is not int for x in term):
            raise ValueError("each cut must be two JSON integers")
        s, w = term
        if not 0 <= s < 1 << n or w <= 0:
            raise ValueError("invalid mask or nonpositive weight")
        terms[s] = terms.get(s, 0) + w
    fixed = sum(w * sum((e & s) in (0, e) for e in edges) for s, w in terms.items())
    budget = 18 * sum(terms.values())
    def margin(m):
        fee = sum(w * min((m & s).bit_count(), 1 + (m & ~s).bit_count())
                  for s, w in terms.items())
        return budget - fixed - a * fee
    sets = list(maximal(rows))
    least, witness = min((margin(m), m) for m in sets)
    return dict(status="pass" if least > 0 else "fail", vertices=n, edges=len(edges),
                attachments=a, distinct_cuts=len(terms), total_weight=sum(terms.values()),
                maximal_sets=len(sets), worst_mask=witness, minimum_margin=least,
                weighted_loss=budget-least, strict_upper_bound=budget,
                units="weighted ordinary edges",
                scope="One certificate for one labeled base. Failure rejects only the supplied weights.")
