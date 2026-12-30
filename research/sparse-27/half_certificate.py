"""Turn a checked sparse half into standalone Lean 4 source."""
from pathlib import Path
from edge_anchors import _adjacency


def lean_groups(n, pairs, width=32):
    """Each pair is a packed upper triangle and a subset mask."""
    if (type(n) is not int or n < 1 or not pairs or type(width) is not int or width < 1
            or any(type(x) is not int or x < 0 for pair in pairs for x in pair)):
        raise ValueError("expected a positive order, nonempty natural pairs and a positive width")
    template = Path(__file__).with_name("Certificates.lean")
    source = template.read_text()+"\nnamespace HalfCertificate\n"
    for block, start in enumerate(range(0, len(pairs), width)):
        rows = [f"  (0x{g:x}, 0x{h:x})" for g, h in pairs[start:start+width]]
        source += f"\ndef group{block} : List (Nat × Nat) := [\n"+",\n".join(rows)+"]\n"
        source += f"""theorem verified{block} : ∀ p ∈ group{block}, HasHalf {n} p.1 :=
  certify {n} group{block} (by decide +kernel)
#print axioms verified{block}
"""
    return source+"end HalfCertificate\n"


def half_certificate(vertices, edges, subset):
    """Validate the edges, labels and score before emitting a proof for this packed graph."""
    n = vertices
    if type(n) is not int or not 1 <= n <= 128:
        raise ValueError("expected 1..128 vertices")
    adj = _adjacency(n, edges)
    if (type(subset) is not list or any(type(i) is not int or not 0 <= i < n for i in subset)
            or len(subset) != n//2 or len(set(subset)) != n//2):
        raise ValueError("expected exactly floor(n/2) distinct vertex labels")
    chosen = set(subset)
    hits = [[i, j] for i in sorted(chosen) for j in sorted(adj[i] & chosen) if i < j]
    if 50*len(hits) > n*n:
        raise ValueError("the supplied half exceeds the edge budget")
    g = sum(1 << (n*min(i, j)+max(i, j)) for i, j in edges)
    h = sum(1 << v for v in chosen)
    return dict(vertices=n, subset=sorted(chosen), edges=len(hits), induced=hits, budget=n*n//50,
                graph_hex=hex(g), subset_hex=hex(h), lean=lean_groups(n, [(g, h)]),
                status="source_generated",
                scope="Lean source for the packed instance only. Compile it to check the proof. "
                      "The translation from the input edge list is external.")
