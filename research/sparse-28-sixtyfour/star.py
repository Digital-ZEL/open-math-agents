"""Check the last five-deficient-vertex case by the columns of its eight-set."""

from collections import Counter
from itertools import combinations_with_replacement, product
import json


def balanced_words(pairs, low):
    """Each of eight columns chooses a side of each pair and a subset of low rows."""
    k = len(pairs)
    target = (4,) * k + low
    alphabet = []
    for col in product((0, 1), repeat=len(target)):
        hits = sum(pair[col[i]] for i, pair in enumerate(pairs)) + sum(col[k:])
        if hits == 7:
            alphabet.append(col)

    def append(first, due, word):
        if len(word) == 8:
            masks = [sum(bit << j for j, bit in enumerate(row)) for row in zip(*word)]
            heavy = tuple(t for m in masks[:k] for t in (255 ^ m, m))
            if len(set(heavy)) == 2 * k:
                yield heavy, masks[k:]
            return
        for j in range(first, len(alphabet)):
            col = alphabet[j]
            rest = tuple(a - b for a, b in zip(due, col))
            if min(rest) >= 0 and max(rest) <= 7 - len(word):
                yield from append(j, rest, word + [col])

    yield from append(0, target, [])


def enough(heavy, singles, counts):
    """Allow all disjoint pairs, even those in the same group B_i."""
    all_rows = list(singles)
    for mask, n in zip(heavy, counts, strict=True):
        all_rows.extend([mask] * n)
    if len(all_rows) != 15:
        raise ValueError("wrong number of rows")
    return all(sum(not (s & t) for s in all_rows) >= 8 - t.bit_count() for t in all_rows)


def audit():
    table = {}
    sides = list(combinations_with_replacement(range(2, 5), 2))
    # Two rows of size two are excluded directly in the proof.
    for low in [(2, 3, 3), (3, 3, 3, 3)]:
        row = Counter()
        for k in (2, 3):
            for pairs in combinations_with_replacement(sides, k):
                counts = sum(pairs, ())
                if sum(counts) + len(low) != 15:
                    continue
                row["sizes"] += 1
                for heavy, small in balanced_words(pairs, low):
                    row["words"] += 1
                    if not enough(heavy, small, counts):
                        continue
                    row["degree"] += 1
                    # At a tight row every disjoint row is a forced neighbor.
                    if low == (2, 3, 3):
                        limits = [sum(n for t, n in zip(heavy, counts) if not s & t)
                                  for s in small[1:]]
                        if max(limits) <= 3:
                            row["forced_triangle"] += 1
                            continue
                    raise ValueError(f"unresolved word {pairs} {heavy} {small}")
        table["".join(map(str, low))] = dict(row)
    return table


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
