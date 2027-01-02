## Statement check for orders at most nine

Every nonempty finite simple graph of minimum degree at least three on at most nine vertices has a four-cycle. This elementary check uses no pathwidth assumption.

Suppose there is no four-cycle. The two-edge paths from a fixed vertex v that do not immediately reverse have distinct endpoints, since two different intermediate vertices leading to the same endpoint would give a four-cycle. There are at least twice the degree of v such paths. Hence 2 deg(v) ≤ n − 1.

If any vertex v has degree at least four, then n = 9 and its degree is four. The eight endpoints exhaust the other vertices and every neighbor of v has degree exactly three. Each of the four vertices outside the closed neighborhood has exactly one neighbor among the neighbors of v, so it needs at least two neighbors among the other three outside vertices. A graph on four vertices of minimum degree two contains a four-cycle because its complement is a matching. This is impossible.

Thus the graph is cubic. The degree sum and the path bound force n = 8. From any vertex there are six distinct endpoints but only four vertices outside the closed neighborhood. Thus every vertex lies in a triangle. Two different triangles cannot share an edge, as their union would contain a four-cycle. They also cannot share just one vertex because its degree would be at least four. The triangles therefore partition eight vertices into triples, a contradiction.

As a boundary case, the Petersen graph has order ten, is cubic, and has no four-cycle. It has an eight-cycle, so it is not a counterexample to Erdős #64.

Run `python3 small.py` to check all labelled graphs of orders one through seven. Run `python3 small2.py` to search only graphs meeting the degree bounds with no repeated pair of neighbors through order nine. The first procedure gives explicit witnesses and the second should print zero for each order. This is an elementary scope check, with no claim of novelty.
