"""Measure the effect of changing pivot on the 33-edge witness file."""
from collections import Counter
from audit import decode, require
from pivot_choice import pivot_choice


def scan(path):
    minima = Counter()
    with open(path) as f:
        for line in f:
            edges = decode(line, 33)[2]
            result = pivot_choice(26, edges)
            require([25, 33] in result["costs"], "original pivot")
            for i, cost in result["costs"]:
                deleted = {i}
                for edge in edges:
                    if i in edge:
                        deleted.update(edge)
                require(sum(deleted.isdisjoint(edge) for edge in edges) == cost, "direct deletion")
            minima[result["residual_edges"]] += 1
    print("Minimum residual edges and multiplicity among terminal assignments")
    for value, count in sorted(minima.items()):
        print(value, count)


if __name__ == "__main__":
    scan("terminal-33.txt")
