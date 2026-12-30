"""Project the four remaining edge counts onto the 12,172 possible cores."""
from collections import Counter
from anchor_bounds import anchor_bounds
from check_witnesses import core, require
from pathlib import Path
import json


def screen():
    cases = {m: Counter() for m in range(36, 40)}
    require(len(Path("core10.txt").read_text().splitlines()) == 12172, "stream size")
    for i in range(12172):
        edges = [list(pair) for pair in core(10, i)]
        result = anchor_bounds(edges)
        for m in result["residuals"]:
            cases[m][len(edges)] += 1
    return {m: dict(sorted(row.items())) for m, row in cases.items()}


if __name__ == "__main__":
    print(json.dumps(screen(), indent=2))
