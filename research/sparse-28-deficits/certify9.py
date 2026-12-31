"""Relabel the witness first and emit kernel checks in triangular edge order."""

import sys
from nine_check import ROOT, decode, require, nodes


def packed(g, h):
    require(0 <= h < 1 << 28 and h.bit_count() == 14, "half mask")
    order = list(nodes(h)) + list(nodes(((1 << 28) - 1) ^ h))
    code = 0
    for j, v in enumerate(order):
        for i in range(j):
            if g[v] >> order[i] & 1:
                code |= 1 << (j * (j - 1) // 2 + i)
    restored = [0] * 28
    k = 0
    for j, v in enumerate(order):
        for u in order[:j]:
            if code >> k & 1:
                restored[u] |= 1 << v
                restored[v] |= 1 << u
            k += 1
    require(tuple(restored) == tuple(g) and k == 378, "relabeling")
    return code


def emit(rows):
    codes = [packed(g, h) for _, _, g, h, _, _ in rows]
    require(codes, "empty batch")
    source = [(ROOT / "NineHalves.lean").read_text(), "\nnamespace NineHalves\n"]
    for idx, start in enumerate(range(0, len(codes), 32)):
        data = ",\n".join(f"  0x{x:x}" for x in codes[start : start + 32])
        source.append(f"""
def batch{idx} : List Nat := [
{data}]
theorem checked{idx} : ∀ g ∈ batch{idx}, firstHalfEdges g ≤ 15 :=
  verify batch{idx} (by decide +kernel)
#print axioms checked{idx}
""")
    return "".join(source) + "end NineHalves\n"


if __name__ == "__main__":
    data = (ROOT / "terminal9.txt").read_text().splitlines()
    lo, hi = map(int, sys.argv[1:]) if len(sys.argv) > 1 else (0, len(data))
    require(0 <= lo < hi <= len(data), "slice bounds")
    print(emit([decode(x) for x in data[lo:hi]]), end="")
