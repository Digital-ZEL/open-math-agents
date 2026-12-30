"""Generate Lean proofs for packed upper-triangle graphs with their given witnesses."""
from pathlib import Path
from check_witnesses import decode, require
from half_certificate import lean_groups
from hashlib import sha256
import sys
import json


def emit(lines, width=32):
    require(bool(lines), "missing certificates")
    pairs = []
    for line in lines:
        _, _, edges, half, score = decode(line)
        g = sum(1 << (28*i+j) for i, j in edges)
        h = sum(1 << v for v in half)
        require([(i, j) for i in range(28) for j in range(28) if g >> (28*i+j) & 1]
                == [tuple(pair) for pair in edges], "packing")
        require(sum(((g >> (28*i)) & h).bit_count() for i in half) == score, "packed cost")
        pairs.append((g, h))
    return lean_groups(28, pairs, width)


if __name__ == "__main__":
    require(len(sys.argv) == 1, "usage: python3 -B certify.py > Checked.lean")
    raw = Path("terminal.txt").read_bytes()
    require(sha256(raw).hexdigest() == json.loads(Path("results.json").read_text())["audit"]["sha256"],
            "certificate digest")
    print(emit(raw.decode("ascii").splitlines()), end="")
