"""Audit the six extremal order-23 graphs. Completeness is an external input."""
from hashlib import sha256
from pathlib import Path
import sys
import tarfile
from edge_anchors import _adjacency


def catalogue(path):
    digest = "0424c19d8a4b00eb449b4c148d27ff38e53a9f1348850451d925b9312f6f7215"
    if sha256(Path(path).read_bytes()).hexdigest() != digest:
        raise ValueError("unexpected McKay archive")
    with tarfile.open(path, "r:") as archive:
        rows = archive.extractfile("minbip23_20x.g6").read().decode("ascii").splitlines()
    if len(set(rows)) != len(rows) or len(rows) != 6:
        raise ValueError("catalogue size")
    degrees = []
    for row in rows:
        if len(row) != 44 or row[0] != "V" or not all(63 <= ord(c) <= 126 for c in row):
            raise ValueError("graph6")
        bits = "".join(format(ord(c)-63, "06b") for c in row[1:])
        pairs = [[i, j] for j in range(23) for i in range(j)]
        edges = [p for p, b in zip(pairs, bits) if b == "1"]
        degrees.append(max(map(len, _adjacency(23, edges))))
    if degrees != [10]*6:
        raise ValueError("unexpected maximum degree")
    return degrees


if __name__ == "__main__":
    print("Maximum degrees in McKay's six extremal graphs", catalogue(sys.argv[1]))
