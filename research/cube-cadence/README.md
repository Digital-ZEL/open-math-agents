# Exact density and pair frequencies for the 37/41 line

Use the 136 templates, positive joins and odd dilations in cube-duet. Take j ≥ 0, u = 2j+1, side n = 82u, q = (41u)² and start t = (37·41u²+1)/2. These are precisely the square lengths with (2t−1)/q = 37/41. Call j a hit when the family certifies minimum support 6q. Its reflection works as well. A miss leaves other constructions open. This is a prescribed interval problem separate from MO 162476.

By the parent classification, a hit means that some member of M (the 54 odd multipliers in 37.json) divides u. Indeed each is squarefree and coprime to 41, so division of 41u² is equivalent to division of u. Write N = lcm(M). For an integer h let C(h) be the frequency of hits at both j and j+h over a period.

* The least period in j is N. The hit density is 0.705276059234 to twelve places.
* The minimum C(h) is 0.468335693130, attained exactly when h is divisible by none of the 48 prime members of M and none of 29, 31, 47, 2257. In particular this is the frequency of adjacent hits at sides differing by 164.
* Among shifts outside the period lattice, the maximum is 0.705219408177, attained exactly when gcd(h,N) = N/107.

Exact fractions are in results.txt. The denominator population is the eligible sides on this one line. This is compatible with density zero among starts at a given large side.

## Proof

Group M by connected components of the graph joining entries with a common prime. There are 48 isolated primes and the blocks {2257}, {1363,3799,5029}, {4309,5053}. Distinct block periods are coprime. For a block B expand the miss indicator

    product over m in B of (1 − [m divides u]) = sum over d of a(d)[d divides u].

The empty subset contributes 1 at d = 1. A new m subtracts each old coefficient from the entry at lcm(d,m). By the Chinese remainder theorem d divides u and e divides u+2h simultaneously on a fraction 1/lcm(d,e) of indices if gcd(d,e) divides h, and never otherwise. All moduli are odd. Thus the block double miss frequency is

    L_B(h) = sum over gcd(d,e) dividing h of a(d)a(e)/lcm(d,e).

Independence across blocks gives D(h) = product of L_B(h), then C(h) = 1 − 2D(0) + D(h). In particular C(0) = 1 − D(0).

For block period b only gcd(h,b) matters. Increasing that divisor by one prime cannot decrease L. Indeed b is squarefree. Fix all residues of u except modulo that prime p. At either index the miss condition on the remaining residue is unrestricted or excludes one value, since each surviving divisibility test forbids the same value there. If both exclude one value, the two forbidden residues coincide when p divides h. Otherwise they are distinct. The other coordinates of h may be kept fixed by CRT. Equality can occur, for instance L for {2257} agrees at 1 and 37.

The finite check in cadence.py evaluates all divisors of every block period. All entries are positive. It checks that each singleton has its minimum off multiples of its member, and each larger block has its minimum precisely off multiples of the nontrivial pairwise gcds within that block. This proves the stated minimum by multiplication. For each proper divisor d of b it computes the relative loss 1 − L_B(d)/L_B(b). The unique smallest loss occurs for b/d = 107 in the block containing 5029 and is strictly positive. Changing further blocks only increases total loss, since the retained fractions multiply. This proves the maximum outside Nℤ. As every such shift gives C(h) strictly below C(0), it also proves minimality of the period.

## Reproduction

With assertions enabled, run Python 3.10+ in this directory.

    python3 cadence.py
    python3 check.py

The second script counts cyclic overlaps directly by rotating one bit per index stored in separate bytes. This checks 124 local divisor cases with largest period 19,105,171. It also rejects treating all 54 divisibility events as independent. Run the parent direct.py and test_duet.py for the input classification. This extension uses a written proof and exact finite checks.
