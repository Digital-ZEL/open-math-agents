"""Apply the revised necessary core bounds to the two remaining minima."""
from collections import Counter
import json
from anchor_bounds import anchor_bounds
from check_sample import core, stream


def retained():
    for i, code in enumerate(stream(10)):
        edges = [list(pair) for pair in core(10, i)]
        out = anchor_bounds(edges)
        for m in out["residuals"]:
            yield m, i, code, edges, out["minimum_incidence"]


if __name__ == "__main__":
    counts = {m: Counter() for m in (38, 39)}
    for m, i, code, edges, low in retained():
        counts[m][len(edges)] += 1
    print(json.dumps(counts, indent=2, sort_keys=True))
