# Excluding 102 edges at order 26

Suppose a maximal triangle-free graph on 26 vertices spans at least 14 edges on every 13 vertices. Under the [previous reductions](https://github.com/Digital-ZEL/open-math-agents/pull/111), **the graph must have exactly 103 edges**. We exclude the other remaining possibility, 102 edges. This is a computer-assisted reduction. The 103-edge case remains open here.

The one-edge case below has a counting proof. For the star and independent cases we give a finite calculation with an enumeration recipe. The final section separately reduces the ten-edge core search. This is partial progress on [Erdős 128](https://www.erdosproblems.com/128).

## Inputs

In the 102-edge case write L for the four degree-seven vertices and F for the 22 remaining vertices, each of degree eight. Every member of F meets L. The earlier argument leaves three possibilities for the graph on L, namely zero edges, one edge or a three-edge star. We use repeatedly that nonadjacent vertices have a common neighbor by maximality.

## One edge is impossible

Let uv be the only edge on L, with w,z the other two vertices. Set X = N(u) minus v and Y = N(v) minus u. These are disjoint six-subsets of F. The remaining ten members of F must each meet w or z. Each of w,z must meet both X and Y to share neighbors with u and v. Of their fourteen incidences this leaves at most ten for the ten remaining vertices. Equality follows. Thus each of w,z meets each of X,Y exactly once. The remaining ten vertices partition into independent sets W,Z of size five according to which of w,z they meet.

Take X, W, v and z together. These thirteen vertices span just one edge besides the edges between X and W, since z has exactly one neighbor in X. Therefore X and W have at least thirteen edges between them. Interchanging u,v or w,z gives the same bound for each of the four pairs between X,Y and W,Z.

Write t for the number of edges between W and Z. Each of the ten vertices there has seven neighbors in F. Consequently

    70−2t ≥ 4·13,    so t ≤ 9.

But w and z share a neighbor a, necessarily in X or Y. It has no neighbor in W or Z by triangle-freeness. Now W, Z, u, v and a give thirteen vertices spanning just t+2 ≤ 11 edges, a contradiction.

## The star forces three dense pairs

Let the center have four neighbors P in F. Write X,Y,Z for the sets of six neighbors in F of the three respective leaves. The four sets partition F because each full vertex meets L and there are exactly 22 incidences to F. They are independent, and the graph on F is 7-regular. The edges among X,Y,Z therefore total 77−28 = 49.

For any two of the six-sets, let n count the edges between them. Remove one vertex from their union and add the center and the third leaf. The resulting thirteen vertices span n minus the removed degree across the pair, plus one. Hence each degree across that pair is at most n−13. Summing on one side yields n ≤ 6(n−13), so n ≥ 16. Every degree across the pair is also positive. Indeed, a vertex must have a common neighbor with the other group's leaf, and it misses the center.

After relabeling, the pair counts XY, XZ, YZ are 16,16,17. Degrees across the first two pairs lie between one and three, and those across the last between one and four.

## Finite check for the star

Label X by six coordinates. Record the six neighborhoods in X of vertices in Y as a multiset of six nonempty subsets. Do the same for Z. For either multiset the sizes total 16, every size is at most three, and each coordinate occurs one to three times.

1. Generate the multisets by taking sizes (1,3,3,3,3,3) or (2,2,3,3,3,3), with nondecreasing subset masks within each size. Filter by the coordinate counts. This gives 72,732 multisets.
2. For Y retain one representative per orbit under all 720 coordinate permutations. There are 172 orbits. For Z use the entire list since the coordinates are now fixed. This gives 12,509,904 ordered trials.
3. Join a Y position to a Z position whenever their subsets are disjoint. This gives a supergraph of the possible edges by triangle-freeness. Discard a trial if any position has zero available neighbors or if, on either side, the sum of available degrees capped individually at four is below 17. Exactly 180 trials remain.
4. For each remaining trial keep **all** the allowed YZ edges. Search the nine-subsets of X ∪ Y ∪ Z. In every trial one spans at most one edge. For a direct test, select index sets R,S,T in X,Y,Z respectively with sizes totaling nine. If the two lists of masks are M,N, compute

       Σ over j in S of |R ∩ Mⱼ| + Σ over k in T of |R ∩ Nₖ|
       + number of pairs (j,k) in S × T with Mⱼ ∩ Nₖ empty.

   The test succeeds as soon as this sum is at most one. Repetitions in the lists represent distinct vertices.

Add the four vertices of L. This contributes three star edges and exactly nine incidences, giving at most thirteen edges on thirteen vertices. This excludes the star.

A separate generation checked the multiset list and the union of all representative orbits. Two implementations agreed on the exact 180 trials after the degree filters. The final witnesses were found in the 22-vertex supergraphs including L and recounted by the displayed formula. This computation uses the earlier reductions and has no end-to-end formal verification.

## Exact overlaps in the independent case

Label the four independent vertices by a,b,c,d. Label each vertex of F by the nonempty subset of these letters to which it is adjacent. Each letter occurs seven times. Labels of adjacent vertices are disjoint, so no vertex can carry all four letters, since it would still need neighbors in F. Each pair of letters occurs together by maximality.

Call the singleton classes A,B,C,D respectively. If a label contains three letters, its five neighbors in F must belong to the singleton class of the omitted letter. Hence each omitted letter occurs on at most two nonsingleton vertices.

There are 28 letter occurrences on 22 vertices. With t triples there are 6−2t doubletons.

* One triple is impossible. All three pairs involving its omitted letter must be supplied by doubletons, but only two such occurrences are available.
* With two triples the omissions must be different, since repeating a triple leaves three pairs to cover with two doubletons. Say the omissions are b,c. We need the doubleton bc. The letters b,c have now each used both available nonsingleton occurrences, so the remaining doubleton is ad.
* With three triples the omissions must all be different, since two distinct triples miss the pair of their omitted letters.

**Two triples.** The singleton sizes are 4,5,5,4 in order. Each vertex of A needs a neighbor in D to share a neighbor with d. Indeed, all nonsingleton labels containing d also contain a. Likewise every vertex of D meets A.

Take A and D, the two deficient vertices b,c, the two triple vertices and the vertex labeled ad. These thirteen vertices span just two edges beyond those between A and D. Thus there are at least twelve edges between A and D.

The vertex labeled bc needs six neighbors in F. Apart from the vertex labeled ad, only A and D are available. It therefore meets at least five vertices of A and D together. These neighbors are independent. It cannot meet all four on either side because every vertex on the other side has a neighbor across and the selection meets both sides. Thus at least two on one side and three on the other are selected. The six forbidden pairs leave at most ten edges, a contradiction.

**Three triples.** Say the omissions are b,c,d. Then A has size four and B,C,D each have size five. The triple vertices use all five vertices in their respective omitted classes as neighbors. Thus in the graph on singleton vertices each member of A has degree seven and every other vertex has degree six. Among B,C,D there are exactly (15·6−4·7)/2 = 31 edges.

But B, C, the deficient vertices a,d and the triple vertex labeled abc form thirteen vertices with just one edge beyond those between B and C. Thus B and C have at least thirteen edges between them. The same applies to the other two pairs, requiring at least 39 in total.

Consequently all six doubletons occur once each, and every singleton class has size four. This proves the asserted intersection pattern.

## Excluding the singleton and doubleton pattern

There are four singleton classes of size four, and six vertices carrying distinct doubletons. In this section we index each doubleton vertex by the two singleton classes it **can** meet. For example, Q(AB) has label cd. It can meet only A, B and Q(CD) within F. Its degree in F is six. Every singleton vertex has degree seven in F.

Only complementary pairs of Q vertices may be adjacent. Choose a subset of these three possible edges, of size r. For each class pair IJ write H(IJ,I), H(IJ,J) for the counts of neighbors of Q(IJ) in I,J. Their sum is five if the complementary edge is present and six otherwise. Each count is at most four. Put all other entries in the row H(IJ) equal to zero.

Let m(IJ) be the number of edges between I and J. The following bounds give a small enumeration.

* The upper bound is 16−H(IJ,I)H(IJ,J) by triangle-freeness.
* For a lower bound take the eight vertices in I and J, the two deficient vertices corresponding to the other classes, and the vertex labeled by the letters of I and J. These eleven vertices span just m(IJ) edges. Add any two of the four Q vertices whose indices meet IJ in one class. Each added vertex Q(K) contributes 1+H(K,I)+H(K,J) edges to the eleven. Also count the edge between the added vertices if present. Let l(IJ) be 14 minus the smallest total contribution over these six choices. Then m(IJ) ≥ l(IJ).
* The sum of the six m values is 38+r. Indeed the singleton vertices have degree sum 112 within F and send 36−2r edges to the Q vertices. At each class I the incident m values total 28 minus the sum of column I of H.

For each of the three complementary pairs of indices there are 3² choices of splits without the edge and 4² with it. Enumerate all 25³ = 15,625 choices. Reject if any lower bound exceeds its upper bound, if the lower bounds sum to more than 38+r, or if at any class their incident sum exceeds the specified total. Two calculations give the following remaining patterns.

**Thirteen choices with r = 0.** At least five of the six splits are (3,3). Take a class incident only with such splits. Nine incidences from three Q vertices into four members of this class force one member to meet all three. It then misses at least three vertices in each other class by triangle-freeness. Thus it has degree at most 3+3 = 6 in F, a contradiction.

**Twelve choices with r = 1.** Up to naming the classes, the edge joins Q(AB) to Q(CD). Both AB and CD have splits (2,3) in that order. The other splits are (3,3). The lower bounds equal six on AB, CD and BD and seven on AC, AD and BC. Their sum is 39, so these are exact counts. No other choices remain.

### Last twelve choices

The following calculation treats the common relabeled pattern.

1. In each class record for each of its four vertices the subset of the three incident Q vertices it meets. Enumerate multisets of four subsets, including the empty subset. The three membership counts are (2,3,3) for A and C and (3,3,3) for B and D, putting the paired class first. This gives six, five, six and five possibilities respectively, or 900 choices. Sorting inside each class loses no solution.
2. In each of AC, AD, BC and BD the common Q vertex forbids a three-by-three rectangle, leaving seven possible edges. Use all seven in each of the first three pairs and omit one of the seven in BD. Discard any choice exceeding degree seven within F, counting Q incidences. This leaves 1,408 choices.
3. For each remaining singleton vertex u let f(u) be its remaining degree to reach seven within F. It must be supplied inside AB or CD. Forbid a pair sharing a Q neighbor or a neighbor across the already drawn edges. For every subset S of A test

       Σ over u in S of f(u) ≤ Σ over v in B of min(f(v), number of allowed neighbors of v in S).

   This follows by counting the needed edges from S. Exactly 60 choices pass. The same test on C,D eliminates all 60.

An independent traversal selected the actual edges in the order AC, AD, BC, BD, AB, CD, enforcing the prescribed totals and rejecting triangles or excess degrees. It likewise left 1,408 choices after BD, 60 after AB and none after CD. The calculation rules out the final pattern and hence the entire 102-edge case.

## Consequence for the ten-edge search

At 103 edges there are two missing degree units, so the only degree patterns are one vertex of degree six or two vertices of degree seven, with all others of degree eight. For a full vertex x minimizing the residual edge count, the 17 vertices T outside its closed neighborhood span 39 edges. Take a full neighbor y maximizing the number of edges on the ten vertices Z in T outside its neighborhood. Write A for the seven neighbors of y in T. As in [the previous enumeration](https://github.com/Digital-ZEL/open-math-agents/pull/111), each other neighbor of x gives a column consisting of its neighbors in T. The seven column sizes sum to 103−39−8−7 = 49, so **all seven columns must have size seven**.

We resumed the 25,994 ten-edge profiles, retaining every cutoff at a limit of 36,000 internal prefix visits. **15,616 profiles were exhausted and excluded.** A second traversal without a visit limit on those profiles reproduced all 4,722 preliminary assignments reaching the marked pair test and their candidate lists. Direct ten-set checks agreed. After the marked pair test, 2,626 assignments lacked any size-seven candidate. For each of the remaining 2,096 even the union of the coverage supplied by all size-seven candidates was insufficient. Specifically, every core vertex must occur in a column, and every nonadjacent pair in T meeting Z with no common neighbor in T must occur together in a column, by maximality. Two checks agreed on failure of these requirements. A separate multiset search also failed with the weaker total of 48. The searches share the earlier inputs and reductions.

| Core edges | Open profiles | Open cores |
|---:|---:|---:|
| 8 | 130,418 | 186 |
| 9 | 179,536 | 390 |
| 10 | 10,378 | 450 |
| Total | 320,332 | 1,026 |
