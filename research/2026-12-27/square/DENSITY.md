# Why the remaining inputs have density 1/16

This note concerns the **inputs still requiring an escape argument**, not the density of divergent orbits. The map is the one in [OEIS A326823](https://oeis.org/A326823). We use the unstopped map $f$ even at 1 and 11.

**Status.** The argument below is a mathematical derivation. The orbit lemmas and reduction are proved in [Runs.lean](Runs.lean) and [Landing.lean](Landing.lean). [TailMass.lean](TailMass.lean) checks the telescoping series and its normalization. The passage from integer frequencies to areas, including the geometric integration, has not been formalized in Lean. The finite counts in [split.json](split.json) are separate evidence.

## Statement

Put $q=\lfloor\sqrt x\rfloor$. Take the positive integers $x$ with all five properties below.

1. $q\ge 5$.
2. $x$ is odd.
3. $q$ is odd.
4. $\lfloor\sqrt{f(x)}\rfloor$ is odd.
5. There is no positive $m<x$ with $f(m)=x$.

Call this set $D$. It is the input domain of H2 in [PR 387635](https://github.com/lefttosolve2/open-math-agents/pull/387635). Starting at $x$ in $D$, let $K$ be the first index at which the integer square root is even. Then $K\ge2$, and $z=f^K(x)$ is still odd. Here and below a superscript on $f$ denotes iteration. Let $S=\lfloor\sqrt z\rfloor+1$ and write $S^2-z=2^v u$ with $u$ odd. Split $D$ into two disjoint sets.

* In $L$, the divisibility $2^K\mid S^2-u$ holds. The orbit reaches $(S^2-u)/2^K$ strictly between $x$ and $(q+2)^2$.
* In $I$, that divisibility fails. The uninterrupted chain of halvings stops early. Later iterates may still escape.

Their natural densities, among **all** positive integers, are

$$
d(D)=\frac{1}{16}+\frac{1}{32\sqrt2},\qquad
d(L)=\frac{1}{32\sqrt2},\qquad
d(I)=\frac{1}{16}.
$$

The theorem NextSquare.reduced_interrupted reduces the conjecture to proving escape for every member of $I$. A positive density for $I$ gives no evidence for or against convergence of its orbits.

## 1. Coordinates and the predecessor cut

Write $a=\sqrt2$, $s=q+1$, $t=\lfloor\sqrt{x+s^2}\rfloor+1$. Both $s$ and $t$ must be even. Use coordinates

$$
d=\frac{s^2-x}{2s},\qquad p=\frac{t^2-2s^2}{2s}.
$$

For fixed even $s$, the $s$ odd integers from $(s-1)^2$ to $s^2-1$ give midpoint samples of $0<d<1$. The condition $(t-1)^2\le x+s^2<t^2$ is exactly $0<d+p\le (2t-1)/(2s)$. Since $t=as+O(1)$, the limiting region is

$$
0<d<1,\qquad -d<p<a-d.
$$

For each choice $t\equiv0$ or $2\pmod4$ the area element here is $dd\,dp/(16a)$. To see the normalization, the odd starts in even-$s$ bands have total weight $\sum_{s\le\sqrt N,\ s\text{ even}}s=N/4+O(\sqrt N)$. The final incomplete band costs only $O(\sqrt N)$. By equidistribution of irrational rotations, $as$ modulo 4 is uniform as $s$ runs through even integers. The same limit with weights $s$ follows by partial summation. For a fixed residue of $t$, the displacement $t-as$ therefore has intensity $1/4$ on the bounded interval in question. Use $p=a(t-as)+O(1/s)$ to obtain the additional factor $1/(4a)$. More explicitly, approximate the region by finite unions of rectangles in $d$ and $t-as$. The midpoint grid gives the length in $d$ with error $O(1/s)$ per rectangle after normalization within a band. Weighted equidistribution gives the other length divided by 4. Rectangle approximations from both sides agree since the boundaries have area zero. The same argument applies to every finite subdivision below.

A smaller predecessor must be odd. Its upper root $j$ must be even, and $2j^2-2j+1\le x<2j^2$. Conversely these inequalities with $j$ even give the predecessor $x-j^2$. This is equivalent, up to an endpoint error $O(1/s)$, to finding an even integer in the interval $(\sqrt{x/2},\sqrt{x/2}+1/2]$. Now

$$
t/2-\sqrt{x/2}=(p+2d)/(2a)+O(1/s).
$$

The limiting displacement is strictly between 0 and 1. Thus only $t\equiv0\pmod4$ can furnish a predecessor, and it removes the part with $p+2d<a$. Boundaries have zero area. After summing the two residues the measure is therefore

$$
\frac{1+\mathbf1_{p+2d>a}}{16a}\,dd\,dp .
$$

The unnormalized area is $a+1/2$, since the additional strip has width $d$ at height $d$. This proves the value of $d(D)$.

## 2. Length of the odd-root run

Set $x_i=f^i(x)$, $s_i=\lfloor\sqrt{x_i}\rfloor+1$ and $g_i=s_i^2-x_i$. When $i$ and $i+1$ are still inside the run, the integer root of $x_{i+2}$ can only be $2s_i-1$ or $2s_i$ by NextSquare.narrow. Thus the next upper root continues the run precisely when it equals $2s_i$. This is equivalent to the predicted gap $2g_i-g_{i+1}$ being positive. Equality is a stop because the square is required to be strictly greater than the input.

Initially $g_0=2sd$ and $g_1=2s(d+p)$. The normalized predicted gaps are

$$
d+\frac{1-(-2)^i}{3}p.
$$

They give actual gaps up to the first nonpositive prediction, at which index the run ends. The ratio $h=p/d$ cannot vanish for an integer start because $t^2\ne 2s^2$. Positive $h$ eventually fails at an even index and negative $h$ at an odd index. The invariant $2g_i+g_{i+1}$ and the doubling of $|g_i-g_{i+1}|$ give the equivalent bound in NextSquare.run_bound.

Write $b_i=3/((-2)^i-1)$. For $K\ge k$, impose all the predicted inequalities through $i=k-1$. The permitted interval of $h$ for $k=2$ is $(-1,\infty)$. For $k\ge3$ it lies between $b_{k-2}$ and $b_{k-1}$ since the positive endpoints decrease and the negative endpoints increase toward zero.

## 3. Counting the divisibility condition

Fix $K=k$ and an even upper root $s$. For each possible $t$, the admissible $x$ form a bounded number of intervals after intersecting the original bands, the predecessor cut and the linear gap tests. Inside each interval $x_k=x+c$ for a constant $c$, and $S$ is fixed by the last two-root bound. Thus $G=S^2-c-x$ runs through consecutive positive even numbers in reverse order. The choice of $S$ makes it odd, so $S^2$ is odd.

For each fixed $v\ge1$, the proportion of these even gaps with valuation $v$ and odd part congruent to $S^2$ modulo $2^k$ is $2^{1-v-k}$ up to an endpoint error of at most one count per interval. Indeed they constitute one residue class modulo $2^{v+k}$ among the even numbers. Summing gives the fraction $2^{1-k}$. For rigor, truncate at $v=V$, let $N$ tend to infinity and then let $V$ grow. The discarded proportion is bounded by $2^{-V}$ up to interval endpoint errors, whose total for fixed $k,V$ is $O_{k,V}(\sqrt N)$. No independence assumption between successive states is needed.

## 4. The area integral

Let $C_k$ be the unnormalized area for $K\ge k$ using the weight in Section 1. Change variables to $h=p/d$, retaining $d$. The Jacobian is $d$ and $d$ runs from zero to $M=\min(1,a/(h+1))$. The extra copy begins above $a/(h+2)$ if that point lies below $M$. Integrating in $d$ gives

$$
W(h)=
\begin{cases}
1/2 & -1<h<a-2,\\
1-1/(h+2)^2 & a-2\le h<a-1,\\
2/(h+1)^2-1/(h+2)^2 & a-1\le h.
\end{cases}
$$

Let $F(h)=\int_0^h W(y)\,dy$. In the middle interval this is $h+1/(h+2)-1/2$. Integration gives $F(-1)=a-2$, $F(1)=2a-13/6$, $F(-1/3)=-7/30$, and $F(\infty)=2a-3/2$. Thus

$$
C_2=a+1/2,\qquad C_3=a-1/6,\qquad C_4=2a-29/15.
$$

For $k\ge5$ both endpoints lie in the middle interval. This gives

$$
C_k=(-1)^{k-1}\big(F(b_{k-1})-F(b_{k-2})\big).
$$

The intervals shrink to zero, so $C_k\to0$. Truncation at a fixed $k$ leaves at most the density $C_k/(16a)$ untreated. This justifies passing from the fixed-length limits to the full natural densities.

## 5. Summing the tail

The mass of successful landings before normalization is $\sum_{k\ge2}2^{1-k}(C_k-C_{k+1})$. Subtract from $C_2$ and collect coefficients. The mass of the interrupted cases is

$$
16a\,d(I)=C_2/2+C_3/4+C_4/8+\sum_{k\ge5}2^{1-k}C_k.
$$

Put $r=-1/2$. On the middle interval, substitution gives $F(b_i)=b_i-rb_{i+1}$ for $i\ge3$. Consequently the tail is a telescoping sum,

$$
\sum_{i\ge4}r^i\big(F(b_i)-F(b_{i-1})\big)
= r^4(b_4-b_3)=\frac{1}{16}\left(\frac15+\frac13\right)=\frac1{30}.
$$

The omitted end term after $N$ summands is $r^{N+4}(b_{N+4}-b_{N+3})$, which tends to zero. The first three terms add to $a-1/30$. Dividing by $16a$ gives $d(I)=1/16$ and subtraction gives $d(L)=1/(32a)$.

## Scope and credit

The [Left to Solve discussion](https://lefttosolve.com/p/oeis-a326823) records earlier gap recurrences and first-peak work by PianothShaveck and wzwzwz9394, displacement and predecessor ideas by MacChan1203, and a useful obstruction from ilpoli. The example 313 first returns to equal numbers of additions and halvings at 363, beyond the proposed interval since $19^2=361$. This is why the uninterrupted-halving condition matters. These single-run frequencies give no independence or recurrence law for successive runs of one orbit. No claim of priority is made.
