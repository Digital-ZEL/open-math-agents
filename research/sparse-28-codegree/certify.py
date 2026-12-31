"""Emit kernel proofs for every packed terminal graph."""

from replay import audit, ROOT, require


def generate(records):
    lines = []
    for _, _, _, h, adj, _ in records:
        g = sum(1 << (28 * i + j) for i in range(28) for j in range(i + 1, 28) if adj[i] >> j & 1)
        for i, mask in enumerate(adj):
            restored = sum(
                1 << j for j in range(28) if i != j and g >> (28 * min(i, j) + max(i, j)) & 1
            )
            require(restored == mask, "packing")
        lines.append(f"  (0x{g:x}, 0x{h:x})")
    require(lines, "no witnesses")
    s = (ROOT / "Local.lean").read_text() + "\nnamespace LocalHalf\n"
    for i, start in enumerate(range(0, len(lines), 16)):
        s += (
            f"\ndef group{i} : List (Nat × Nat) := [\n"
            + ",\n".join(lines[start : start + 16])
            + "]\n"
        )
        s += f"""theorem checked{i} : ∀ p ∈ group{i}, Conclusion p.1 :=
  verify group{i} (by decide +kernel)
#print axioms checked{i}
"""
    return s + "end LocalHalf\n"


if __name__ == "__main__":
    print(generate(audit()), end="")
