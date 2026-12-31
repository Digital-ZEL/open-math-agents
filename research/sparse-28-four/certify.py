"""Emit kernel checks directly on the 28 adjacency masks, without a relabeling."""

import json
from audit import ROOT, decode


def emit():
    source = [(ROOT / "Four.lean").read_text(), "\nnamespace Four\nset_option maxRecDepth 8192\nset_option maxHeartbeats 8000000\n"]
    for i, row in enumerate(json.loads((ROOT / "terminal.json").read_text())):
        _, g = decode(row)
        h = sum(1 << j for j in row["half"])
        source.append(f"""
def g{i} : List Nat := {list(g)}
def h{i} : Nat := {h}
theorem record{i} : graphOK g{i} = true ∧ ∃ s, s < 2^28 ∧ weight s = 14 ∧ cost g{i} s ≤ 15 :=
  certify g{i} h{i} (by decide +kernel)
#print axioms record{i}
""")
    return "".join(source) + "end Four\n"


if __name__ == "__main__":
    print(emit(), end="")
