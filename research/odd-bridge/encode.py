"""Generate a Lean certificate from nonnegative integer cells with a prescribed start.

Run with SIDE START FILE, where FILE contains [[[x,y,z],value],...].
The result is a candidate proof. Check the source and run Lean before using it.
"""
import argparse
from collections import defaultdict
from itertools import accumulate
import json
from pathlib import Path


def field(values):
    bits = max(1, max(values).bit_length())
    # Pack in small blocks so the cost stays linear in the number of cells.
    buf = bytearray()
    for start in range(0, len(values), 64):
        block = values[start:start + 64]
        word = sum(v << (i * bits) for i, v in enumerate(block))
        buf.extend(word.to_bytes((len(block)*bits + 7)//8, "little"))
    packed = int.from_bytes(buf, "little")
    return f"Sparse.field {bits} {hex(packed)}"


def encode(n, a, cells):
    if type(n) is not int or type(a) is not int or n < 3 or a < 0:
        raise ValueError("requires integer side >= 3 and nonnegative integer start")
    cells = sorted(cells)
    size = len(cells)
    total = 3*n*n
    seen = set()
    groups = defaultdict(list)
    values = dict(x=[], y=[], z=[], w=[], partialSum=[], axis=[], u=[], v=[], left=[], right=[], index=[])
    for i, (point, weight) in enumerate(cells):
        x, y, z = point
        if any(type(j) is not int or not 0 <= j < n for j in point) or tuple(point) in seen:
            raise ValueError("invalid or repeated position")
        seen.add(tuple(point))
        if type(weight) is not int or weight <= 0:
            raise ValueError("positive integer entries required")
        for key, v in zip("xyzw", [x, y, z, weight]):
            values[key].append(v)
        for key in [(0,y,z), (1,x,z), (2,x,y)]:
            groups[key].append(i)
    values["partialSum"] = list(accumulate(values["w"], initial=0))
    if 6*values["partialSum"][-1] != total*(2*a+total-1):
        raise ValueError("incorrect total weight")
    targets = [None] * total
    for d in range(3):
        for u in range(n):
            for v in range(n):
                ids = groups[d,u,v]
                if len(ids) > 2:
                    raise ValueError("at most two occupied cells per line")
                k = sum(values["w"][i] for i in ids) - a
                if not 0 <= k < total or targets[k] is not None:
                    raise ValueError("repeated or out-of-range line sum")
                # At start zero an empty line can point twice at any mark.
                targets[k] = (d,u,v,ids[0] if ids else 0,ids[-1] if ids else 0)
                values["index"].append(k)
    for key, seq in zip(["axis","u","v","left","right"], zip(*targets)):
        values[key] = seq
    name = f"Band{n}At{a}"
    depth = (max(total, size)-1).bit_length()
    fields = "".join(f"  {key} := {field(seq)}\n" for key, seq in values.items())
    return f"""import IntervalSamples

namespace NumberCube.{name}

/-- Little-endian fields for the occupied cells, prefix totals and line indices. -/
def data : Sparse.Data where
{fields}
set_option maxRecDepth 8192 in
set_option maxHeartbeats 20000000 in
theorem sharp : IsLeast (fixedSupport {n} {a}) (correctedFloor {n} {a}) := by
  exact IntervalSamples.sharp {n} {size} {a} data {depth} (by decide) (by decide) (by decide +kernel)

end NumberCube.{name}
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side", type=int)
    parser.add_argument("start", type=int)
    parser.add_argument("file", type=Path)
    args = parser.parse_args()
    print(encode(args.side, args.start, json.loads(args.file.read_bytes())), end="")
