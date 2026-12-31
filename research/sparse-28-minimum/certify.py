"""Generate direct kernel checks in the labeling of each search output."""

from audit import ROOT, read_rows, validate
import argparse


def emit(start=0, stop=None):
    rows = read_rows()
    if stop is None:
        stop = len(rows)
    if not 0 <= start < stop <= len(rows):
        raise ValueError("bad certificate interval")
    yield (ROOT / "Minimum.lean").read_text()
    yield "\nnamespace Minimum\n"
    for i in range(start, stop):
        row = rows[i]
        g = validate(row)
        h = sum(1 << j for j in row["half"])
        e = sum(v.bit_count() for v in g) // 2
        yield f"""
def g{i} : List Nat := {g}
def h{i} : Nat := {h}
theorem record{i} : graphOK g{i} {e} = true ∧ ∃ s, s < 2^28 ∧ weight s = 14 ∧ cost g{i} s ≤ 15 :=
  certify g{i} {e} h{i} (by decide +kernel)
#print axioms record{i}
"""
    yield "end Minimum\n"


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--start", type=int, default=0)
    parser.add_argument("--stop", type=int)
    args = parser.parse_args()
    print("".join(emit(args.start, args.stop)), end="")
