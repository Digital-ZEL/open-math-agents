"""Emit one Lean source containing all terminal checks."""

from audit import audit, require, ROOT


def generate(records):
    lines = []
    for _, adj, x, y, h, *_ in records:
        g = sum(1 << (28 * i + j) for i in range(28) for j in range(i + 1, 28) if adj[i] >> j & 1)
        for i, mask in enumerate(adj):
            rebuilt = sum(
                1 << j for j in range(28) if j != i and g >> (28 * min(i, j) + max(i, j)) & 1
            )
            require(rebuilt == mask, "graph packing")
        lines.append(f"  (0x{g:x}, {x}, {y}, 0x{h:x})")
    require(lines, "empty data")
    source = (ROOT / "Regular.lean").read_text() + "\nnamespace Regular\n"
    width = 16
    for k, start in enumerate(range(0, len(lines), width)):
        source += (
            f"\ndef group{k} : List (Nat × Nat × Nat × Nat) := [\n"
            + ",\n".join(lines[start : start + width])
            + "]\n"
        )
        source += f"""theorem checked{k} : ∀ p ∈ group{k}, Conclusion p.1 :=
  verify group{k} (by decide +kernel)
#print axioms checked{k}
"""
    return source + "end Regular\n"


if __name__ == "__main__":
    print(generate(audit()), end="")
