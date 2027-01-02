# No 41-edge residual at 115 edges

Let G be a maximal triangle-free graph on 28 vertices of maximum degree nine. Suppose that every fourteen vertices span at least sixteen edges. Choose a degree-nine vertex x and write T for the eighteen vertices outside its closed neighborhood.

**If G has 115 edges, T cannot span 41 edges.** Together with the [upper bound](residual115.md), this forces every such residual to have at most 40 edges. It does not exclude 40.

## Costs on small sets

Suppose G has 115 edges and T spans exactly 41. Let R be the number of edges of T. The nine neighbors of x, called owners, are independent. The neighbors of each owner in T form a column of size at most eight. A row i of T has weight w(i) equal to the number of columns containing it. This is positive by maximality, since i and x need a common neighbor. Write W for total weight. Then R + W = 106 and W = 65.

For S in T write e(S) for its internal edge count, d(S) for the sum of its degrees in T and f(S) = w(S) + e(S). Any thirteen rows span at least sixteen edges by adjoining x. Deleting vertices and averaging gives floors 19 and 22 for fourteen and fifteen rows.

Sixteen rows span at least 28 edges. Indeed the averaging floor is 26. At 26 the maximum degree is at most four by the fifteen-row floor. At least four vertices have degree four. Deleting two nonadjacent ones contradicts the fourteen-row floor. At 27 the maximum degree is at most five. If it is at most four, at least six vertices have degree four. By R(3,3) = 6 three of them are independent, impossible on deletion. If it is five, deleting a vertex of degree five leaves fifteen vertices with 22 edges and maximum degree at most three. At least fourteen of them have degree three. At least four neighbors of the deleted vertex thus had degree four before deletion. They are independent, giving the same contradiction.

Consequently d(S) − e(S) is at most R minus 28, 22, 19, 16 for sets of size 2, 3, 4, 5 respectively. For a singleton we may use R − 32 since 9 − w(i) ≤ 8 and R ≥ 41.

Five rows have f ≥ 16 by adjoining all owners. Summing over one-row extensions of an s-set gives (17 − s)f(S) + W + d(S) − e(S). At s = 4 this gives 224 ≤ 13f(S) + 87, so f ≥ 11. At s = 3 it gives 165 ≤ 14f(S) + 84, so f ≥ 6.

For a pair P of cost p define the cost of each other row i as w(i) plus its number of neighbors in P. These sixteen costs sum to at most 78 − p. Each is at least 6 − p. If p ≤ 3, at most five costs are at most four, since six would contain an independent triple, contradicting the five-row bound.

* At p = 2 the sum forces at least four fours. The fours form a clique by the four-row bound, impossible.
* At p = 3 at most one cost is three by the four-row bound. If present, at least three others are four. They all see the three by that same bound, so are independent, impossible with P.
* Thus if p = 3, equality holds. Five costs are four and eleven are five. The fours have neither a triangle nor an independent triple. Each vertex among them has degree two there, so they induce a five-cycle. Removing P leaves exactly 28 edges since the bound on d(P) − e(P) is tight.

## Ordinary case

First suppose every pair costs at least four. At most one weight is one. A one must see every two, so three twos in its presence would give a four-set of cost ten.

## Deficit and the initial lists

Let L consist of k rows of weight less than four and let U be the remaining rows of T. Define D as the sum of the shortfalls below four on L. There is no independent five-set in L. Every row has at most four neighbors in L. In particular there cannot be thirteen threes, which would require 39 incidences in nine columns with at most four such rows each.

Nor can twelve light rows include a vertex v of weight at most two. Choose seven nonneighbors of v among the other eleven. An independent triple in these seven together with v costs at most eleven. Each of the other eight light rows must see at least two of these four vertices. The four have at most sixteen edges to the eight, so each of the eight must see exactly two. The graph on the seven therefore has maximum degree at most two, since any three neighbors of one vertex would be an independent triple violating exactness. But there is an independent triple by R(3,3) = 6. Its four other vertices in the seven need eight edges into that triple, exceeding the six available.

For D ≥ 13 take the shortest prefix in nondecreasing light weight order reaching 13. The preceding arguments leave only prefixes of length at most eleven. The five cheapest weights sum to at least ten by Mantel's theorem. For each such prefix enumerate triangle-free light graphs of maximum degree four, retaining the cost floors 4, 6, 11, 16 at sizes two through five. No prefix survives. To see that the symmetry reduction in the checker is safe, choose a labeling minimizing the upper triangle of the adjacency matrix in row order among permutations of equal weights. The adjacency histories of two consecutive equal-weight vertices on their common earlier rows must be in lexicographic order, since swapping them otherwise decreases that triangle.

Now 7 ≤ D ≤ 12 and the excess above four is at most D − 7. Also k ≥ 3 since there is at most one one. Enumerating the positive nondecreasing lists with these restrictions, W = 65 and the stated cheapest-five and one-two restrictions gives 173 lists.

## Column prices

For any owner column, the two through five cheapest entries, when present, meet the cost floors above by independence. Six entries sum to at least 22 by adjoining the other eight owners. For seven entries in column A, subtract one for every entry also in any fixed other column B. Their adjusted sum must be at least 23 by adjoining the seven owners outside A and B. For eight entries the analogous bound after two other columns are discounted is 24.

If a whole column has size m and weight sum t, its intersections with the eight other columns sum to t − m. For m = 7 each intersection is at most t − 23, giving t ≥ 26. For m = 8 every two intersections sum to at most t − 24, giving t ≥ 30.

For each of 50 lists the checker gives prices in ascending order of distinct weights. It enumerates the column types, meaning weight submultisets of size at most eight satisfying the preceding floors. The sum over rows of price times weight exceeds nine times the largest possible price sum of a column. This excludes the list using integer arithmetic alone.

## Light graphs and crossing degrees

For each of the other 123 lists generate light graphs as in the prefix test. Let B be the b rows of weight four. Apply the following necessary tests to each light graph.

For a triple J in L of cost p = 6 or 7, the fifteen other costs into J, defined as for a pair, sum to at most 84 − p. If p = 6 they are all at least five. If p = 7 they are at least four and the fours form a clique by the five-row bound, so at most two occur. Thus the sum of positive excesses above five is at most p − 3. Count actual costs on the other light rows and use the weights alone outside L as lower bounds.

A possible light neighborhood M of a row in B is independent and has size at most four. It meets every four-set of light cost eleven. It must meet J at p = 6. At p = 7 let Z be the other light rows of cost four into J. A miss requires Z contained in M and at most 2 − |Z| rows of B may miss. If b is positive there must be an allowed M.

For each nonempty light set S of size at most five, bound its number of edges to B from above. Use the smaller of the sum of 9 − w(i) over S and 106 − W minus the deletion floor plus e(S), then subtract the sum of degrees in the light graph over S. Compare with b times the minimum of |M ∩ S| over allowed M. If every M meeting J also meets S, require at least b minus the allowed number of misses as well.

This leaves 57 lists. For each, compute a lower bound z on edges inside U. For k = 3, 4 and 5 use 22, 19 and 16. For k ≥ 6 use all light graphs before the extra neighborhood tests. Try candidate counts z in increasing order. Assign each light row a nonnegative crossing degree y(i) at most 9 minus its weight and its light degree. The sum is at most 106 − W − e(L) − z. For each (k − 5)-set S of light rows require

    z + e(S) + y(S) ≥ 16,

since U together with S has order thirteen. The sum of the positive requirements 16 − z − e(S) cannot exceed the available crossing budget times the number of sets through one row. Take the least feasible z over all graphs.

## Exceptional case

Now assume a pair costs three. The pair consists of adjacent ones or a nonadjacent one and two. Its incident edge count in T is at most 15 in either case. As R = 41, the pair has exactly 13 incident edges in T. No outside weight exceeds five. There cannot be three ones. With two ones every outside row sees at most one of them. Thus no two occurs and at most five threes occur. With a one and two as the chosen pair, every other two must see both. In particular there are at most six twos in total, using the five available costs of four.

This gives 28 lists after the cheapest-five test. Put the chosen pair first. For a one and two the chosen two can be first among twos since it is nonadjacent to the one and all other twos see the one. For two ones their order is immaterial. Hence the labeling convention still applies. Use pair floor three, retain the other floors, and impose the equality conditions on the remaining light rows for each pair of cost three. If r of the five cycle vertices have already appeared, each has between 2 − (5 − r) and 2 neighbors among them. For the designated pair, missing cycle vertices can only come from weight four after the light graph has been built. Apply the same triple and neighborhood checks as above when weight four is present. Compute z by the same crossing test, restricting the light graphs to those passing the cycle degree bounds and outside cost tests. This gives 14 lists for the assignment step.

## Assigning columns

Enumerate nine column types as a multiset, using each weight v exactly v times its multiplicity. The column code deliberately allows weaker small-size tests than the price step. It forbids two ones in one column and, in the ordinary case, a one with a two. It checks the four-, five- and six-entry floors and the whole-column bounds at seven and eight.

For a proposed intersection of size i with a column of size seven or eight, discount its i largest entries by one. This maximizes the sum of the cheapest seven adjusted entries since at size eight it minimizes the largest adjusted entry. Require a sum at least 23. This gives a cap on intersections. The forced overlap of two columns at each weight is the positive part of their combined multiplicity minus the available rows of that weight. Reject pairs whose forced overlap exceeds a cap.

For a subfamily of large columns compare the sum of pairwise caps with the minimum total overlap implied by the counts. For qn+r occurrences of a weight with n rows, 0 ≤ r < n, add n times binom(q,2) plus rq. This follows by distributing occurrences as evenly as possible.

Assign U entries first, then light entries. Within an equal-weight block with identical earlier column histories one may select a suffix, since those rows are interchangeable. Check residual multiplicities against remaining slots. For a pair of assigned columns bound the light intersection from below by forced overlap. In an eight-column, any known unshared U entry must still have its original weight after discounting the other column, so the discarded largest entry is at least that large. Enforce the two-intersection bound at size eight as well. On U count pairs still disjoint whose remaining demands fit disjointly into the remaining columns. At least z such pairs are necessary since adjacent rows must have disjoint supports. The prefix skip in the code reuses a failed search only for identical examined column prefixes. No test at that depth reads a later column.


## Additional tests at 41

If an eight-entry column has weight sum t and largest intersection M, then t − 8 ≤ M + 7(t − 24 − M). In particular M ≤ t − 27. The sum of forced intersections cannot exceed t − 8. The pair and largest-intersection bounds also apply to partial assignments, using lower bounds on intersections.

In a completed assignment form a graph H on the rows by joining all pairs with disjoint owner supports. The true residual is a subgraph. Thus the degrees in H capped at 9 minus row weight must sum to at least 82. Each row and its H-neighbors must cover all owners, since any missing owner needs a common neighbor with the row by maximality. Every H-edge with no common H-neighbor is mandatory for the same reason. Enforce the degree caps for these mandatory edges. In H require at least sixteen edges after deleting any five light rows, and impose the lower cost bounds on sets of at most five rows. Each of these tests is necessary even though H need not be triangle-free.

## A marked five-cycle

The exceptional list 113333444444444555 has two adjacent ones. Each three must see exactly one of the ones. Thus the four threes occupy four places of the five-cycle of adjusted cost four. The last place v has weight four and misses both ones. The other eight fours each see exactly one of the ones. The threes form a path and their attachments alternate by triangle-freeness.

Each owner column contains at most two threes. Since v is in four columns, at most five columns can contain two threes. During assignment keep at least one potential v outside every known column containing two threes. A four belonging to both columns containing the ones must be v. In the complete assignment try all orders of the four threes, both possible attachments by reversing the order, and every candidate v. Check the required edges in H. Split the remaining eight fours by which one they see. Each part has size at most five by the degree bound on a one, hence at least three. Erase H-edges internal to either part and require at least thirteen edges remaining inside U, the crossing bound computed for this list.

## Result and reproduction

The ordinary case has 57 runs, 156,318,049 column type multisets and 41,680,820 after pair screening. The exceptional case has 14 runs, 82,248,960 and 33,417,122 respectively. The two searches give **zero surviving assignments**. This is a computer-assisted exclusion.

Save the blocks as `check.py` and `columns.cpp`. Use Python 3.10 or later with assertions enabled and GCC with C++17. The C++ search is specific to inputs generated by this driver. The large lists can take many minutes each. Both final totals must be reached.

```sh
g++ -std=c++17 -fopenmp -O3 columns.cpp -o columns
OMP_NUM_THREADS=3 python3 -B check.py
```

```python
from itertools import combinations,combinations_with_replacement as cr
from functools import lru_cache
from collections import Counter
from pathlib import Path
import os,sys,subprocess
if not __debug__:raise SystemExit('Use Python without -O')
def subsets(V,k):return list(map(frozenset,combinations(V,k)))
@lru_cache(None)
def graphs(w,exception=False):
 if not w:return [()]
 n=len(w)-1;out=[]
 for edges in graphs(w[:n],exception):
  available=[i for i in range(n) if len(edges[i])<4]
  tests=[]
  for j,f in enumerate([3 if exception else 4,6,11,16],1):
   for a in subsets(range(n),j):
    deficit=f-w[n]-sum(w[i] for i in a)-sum(len(edges[i]&a) for i in a)//2
    if deficit>0:tests.append((a,deficit))
  for count in range(min(4,len(available))+1):
   for M in subsets(available,count):
    if any(edges[i]&M for i in M):continue
    if n and w[n]==w[n-1] and tuple(i in M for i in range(n-1))<tuple(i in edges[-1] for i in range(n-1)):continue
    if any(len(M&a)<v for a,v in tests):continue
    if exception:
     if n==1 and w[0]+w[1]+len(M)!=3:continue
     if n>=2 and w[n]+len(M&{0,1}) not in (4,5):continue
    out.append(tuple(edges[i]|{n} if i in M else edges[i] for i in range(n))+(M,))
 return out

def checks(w,g,word):
 n=len(w);N=word.count('4');V=frozenset(range(n));R=106-sum(map(int,word))
 def e(a):return sum(len(g[j]&a) for j in a)//2
 def f(a):return sum(w[j] for j in a)+e(a)
 q=[]
 for a in subsets(V,3):
  p=f(a)
  if p>7:continue
  costs={j:w[j]+len(g[j]&a) for j in V-a}
  z={j for j in costs if costs[j]==4}
  if sum(max(0,i-5) for i in list(costs.values())+list(map(int,word[n:])))>p-3:return False
  q.append((a,z,0 if p==6 else 2-len(z)))
 tight=[a for a in subsets(V,4) if f(a)==11]
 options=[m for i in range(5) for m in subsets(V,i) if not any(g[j]&m for j in m) and all(a&m for a in tight) and all(j&m or (r>0 and z<=m) for j,z,r in q)]
 if not options:return False
 for i in range(1,6):
  for a in subsets(V,i):
   limit=min(R-[0,32,28,22,19,16][i]+e(a),sum(9-w[j] for j in a))-sum(len(g[j]) for j in a)
   if N*min(len(a&m) for m in options)>limit:return False
   if any(limit<N-r and not any((j&m) and not a&m for m in options) for j,z,r in q):return False
 return True
@lru_cache(None)
def minimum(w,R,exception=False):
 n=len(w)
 if n<=5:return {3:22,4:19,5:16}[n]
 answer=46
 for g in graphs(w,exception):
  if exception and not eligible(w,g):continue
  ordered=sorted(range(n),key=lambda i:-len(g[i]))
  parts=[(S,sum(len(g[j]&S) for j in S)//2) for S in subsets(ordered,n-5)]
  p=sum(map(len,g))//2
  for z in range(answer):
   budget=R-z-p
   threshold=sum(max(0,16-z-e) for S,e in parts)
   from math import comb
   if budget<0 or threshold>budget*comb(n-1,n-6):continue
   y={}
   def go(i,left):
    if i==n:return True
    j=ordered[i]
    low=max([0]+[16-z-e-sum(y[t] for t in S-{j}) for S,e in parts if j in S and S-{j}<=y.keys()])
    for k in range(low,min(left,9-w[j]-len(g[j]))+1):
     y[j]=k
     if go(i+1,left-k):return True
     del y[j]
    return False
   if go(0,budget):answer=z;break
 return answer
scores={"222223344444444449": [3, 2, 1, 1], "122333334444444449": [4, 3, 2, 1, 4], "222233334444444449": [3, 2, 1, 3], "222333334444444448": [3, 2, 1, 1], "223333334444444447": [3, 2, 1, 1], "333333334444444445": [5, 2, 2], "123333333444444449": [4, 3, 2, 1, 4], "133333333444444448": [3, 2, 1, 1], "133333333444444457": [3, 2, 1, 1, 1], "222333333444444449": [3, 2, 1, 3], "222333333444444458": [7, 5, 3, 3, 3], "223333333444444448": [3, 2, 1, 1], "223333333444444457": [7, 5, 3, 3, 3], "233333333444444447": [3, 2, 1, 1], "233333333444444456": [2, 2, 1, 1, 1], "333333333444444446": [2, 1, 1], "333333333444444455": [2, 1, 1], "133333333344444449": [2, 2, 1, 1], "133333333344444458": [2, 2, 1, 1, 1], "133333333344444557": [7, 4, 2, 1, 1], "223333333344444449": [3, 2, 1, 3], "223333333344444458": [2, 2, 1, 1, 1], "223333333344444467": [3, 2, 1, 0, 1], "223333333344444557": [5, 4, 2, 1, 1], "223333333344445556": [7, 5, 3, 1, 1], "233333333344444448": [3, 2, 1, 1], "233333333344444457": [2, 2, 1, 1, 1], "233333333344444556": [5, 4, 2, 1, 1], "233333333344445555": [7, 5, 3, 1], "333333333344444447": [2, 1, 1], "333333333344444456": [2, 1, 1, 1], "333333333344444555": [4, 2, 1], "233333333334444449": [2, 2, 1, 1], "233333333334444458": [2, 2, 1, 1, 1], "233333333334444467": [3, 2, 1, 0, 0], "233333333334444557": [3, 2, 1, 1, 0], "233333333334444566": [2, 2, 1, 1, 0], "233333333334445556": [7, 5, 3, 1, 1], "333333333334444448": [2, 1, 1], "333333333334444457": [2, 1, 1, 1], "333333333334444466": [2, 1, 0], "333333333334444556": [2, 1, 0, 0], "333333333334445555": [5, 3, 1], "333333333333444449": [2, 1, 0], "333333333333444458": [2, 1, 1, 0], "333333333333444467": [2, 1, 0, 0], "333333333333444557": [2, 1, 0, 0], "333333333333444566": [2, 1, 1, 0], "333333333333445556": [4, 2, 1, 0], "333333333333455555": [3, 3, 1]}
domain=set()
for k in range(3,13):
 for low in cr([1,2,3],k):
  if low.count(1)>1 or (1 in low and low.count(2)>2):continue
  if not 7<=4*k-sum(low)<=12:continue
  for h in range(6):
   for hi in cr(range(5,10),h):
    w=low+(4,)*(18-k-h)+hi
    if sum(w)==65 and sum(w[:5])>=10:domain.add(''.join(map(str,w)))
assert len(domain)==173 and len(scores)==50 and set(scores)<=domain; print("domain",len(domain))
for word,v in scores.items():
 c=Counter(map(int,word)); assert len(c)==len(v); need=sum(i*n*p for (i,n),p in zip(c.items(),v))
 for size in range(9):
  for m in cr(c,size):
   if any(m.count(i)>c[i] for i in c):continue
   if any(sum(m[:n])<l for n,l in [(2,4),(3,6),(4,11),(5,16),(6,22),(7,26),(8,30)] if n<=size):continue
   assert sum(m.count(i)*p for i,p in zip(c,v))*9<need
print('price checks',len(scores))
for k in range(5,12):
 for low in cr([1,2,3],k):
  if low.count(1)>1 or (1 in low and low.count(2)>2) or sum(low[:5])<10:continue
  if 4*k-sum(low)>=13 and 4*(k-1)-sum(low[:-1])<13:
   assert not graphs(low)
print('short prefixes checked')
inputs=[]
for word in sorted(domain-set(scores)):
 w=tuple(int(t) for t in word if t<'4')
 if any(checks(w,g,word) for g in graphs(w)):
  inputs.append((word,minimum(w,106-sum(map(int,word)))))
def eligible(w,g):
 V=set(range(len(w)))
 for a in subsets(V,2):
  if sum(w[i] for i in a)+int(max(a) in g[min(a)])!=3:continue
  costs={j:w[j]+len(g[j]&a) for j in V-a}
  if set(costs.values())-{4,5}:return False
  F={j for j in costs if costs[j]==4}
  if len(F)>5:return False
  if any(not 2-(5-len(F))<=len(g[j]&F)<=2 for j in F):return False
 return True
def filterword(word):
 w=tuple(int(t) for t in word if t<'4')
 for g in graphs(w,True):
  if not eligible(w,g):continue
  nc=sum(w[i]+len(g[i]&{0,1})==4 for i in range(2,len(w)))
  if nc+word.count('4')<5:continue
  if not word.count('4') or checks(w,g,word):return minimum(w,106-sum(map(int,word)),True)

from itertools import product
exceptional=[]

for W in [65]:
 for a,b,c in product([1,2],range(17),range(17)):
  if a==2 and b or a==1 and not b:continue
  d=3*a+2*b+c
  h=d+W-72
  f=18-h-a-b-c
  if min(h,f)<0:continue
  w='1'*a+'2'*b+'3'*c+'4'*f+'5'*h
  if sum(map(int,w[:5]))<10:continue
  if a==2 and c>5:continue
  if a==1 and b>6:continue
  exceptional.append(w)

assert len(set(exceptional))==len(exceptional)==28
cases=[(w,z) for w in exceptional if (z:=filterword(w)) is not None]

assert len(inputs)==57 and len(cases)==14
for limit,jobs in [(4,inputs),(3,cases)]:
 counts=[0,0,0]
 for w,f in sorted(jobs):
  r=subprocess.check_output(['./columns',w,str(f),str(limit)],text=True).split()
  assert len(r)==4 and r[0]==w
  print(limit,w,f,*r[1:],flush=True)
  assert int(r[3])==0
  counts=[x+int(y) for x,y in zip(counts,r[1:])]
 print('total',limit,len(jobs),*counts,flush=True)
 assert counts==({4:[156318049,41680820,0],3:[82248960,33417122,0]}[limit])
```

```cpp
#include <bits/stdc++.h>
using namespace std;
using Arr=array<int,18>;
int bits(int x){return __builtin_popcount(x);}
string weights;
bool cycleCase;
struct Column{
 string w;
 int sum=0,cap=8,n=0;
 array<int,10> count{};
 vector<int> big,small;
};
vector<Column> types;
using Case=array<unsigned short,9>;
vector<Case> work;
int W[18],order[9],id[9],U[9],L[9],maxShare[9][9],minLight[9][9];
int K,minU,floorPair;
int reached=0;
#pragma omp threadprivate(reached,order,U,L,maxShare,minLight)
long long raw,passed,sol;
bool light(int step,Arr a){
 if(step==9){
  int adj[18]={},tot=0;
  for(int i=0;i<18;i++){
   for(int j=0;j<18;j++)if(!(a[i]&a[j]))adj[i]|=1<<j;
   tot+=min(bits(adj[i]),9-W[i]);
  }
  if(tot<82)return false;
 if(cycleCase){
  // Adopt the two possible alternating attachments of a 4-vertex path.
  bool found=false;
  int h[]={2,3,4,5};
  do{
    int a=h[0],b=h[1],c=h[2],d=h[3];
    if(!(adj[a]>>b&1)||!(adj[b]>>c&1)||!(adj[c]>>d&1))continue;
    if(!(adj[0]>>a&1)||!(adj[0]>>c&1)||!(adj[1]>>b&1)||!(adj[1]>>d&1))continue;
    for(int v=6;v<15;v++){
      if(!(adj[v]>>a&1)||!(adj[v]>>d&1))continue;
      int y=(((1<<15)-1)^63)^(1<<v);
      for(int m=y;m;m=(m-1)&y){
        if(bits(m)<3||bits(m)>5||(m&~adj[0])||((y^m)&~adj[1]))continue;
        int twice=0;
        for(int i=6;i<18;i++){
          int z=adj[i]&~63;
          if(m>>i&1)z&=~m;
          if((m^y)>>i&1)z&=~(y^m);
          twice+=bits(z);
        }
        if(twice>=26){found=true;break;}
      }
      if(found)break;
    }
    if(found)break;
  }while(next_permutation(h,h+4));
  if(!found)return false;
 }
  for(int i=0;i<18;i++){
   int cover=a[i],forced=0;
   for(int t=adj[i];t;t&=t-1){
    int j=__builtin_ctz(t);
    cover|=a[j]; forced+=!(adj[i]&adj[j]);
   }
   if(cover!=511||forced+W[i]>9)return false;
  }
  for(int S=0;S<(1<<K);S++)if(bits(S)==5){
   int residual=((1<<18)-1)^S,twice=0;
   for(int t=residual;t;t&=t-1)twice+=bits(residual&adj[__builtin_ctz(t)]);
   if(twice<32)return false;
  }
  static thread_local unsigned char q[1<<18]={};
  for(int i=0;i<18;i++)for(int t=0;t<1<<i;t++)if(bits(t)<5){
   int u=t|(1<<i);
   q[u]=q[t]+W[i]+bits(t&adj[i]);
   if(q[u]<array<int,6>{0,1,floorPair,6,11,16}[bits(u)])return false;
  }
  return true;
 }
 int j=order[step];
 for(int m:types[j].small){
  bool ok=true;
  for(int k=0;k<K;k++){
   int x=bits(a[k])+((m>>k)&1);
   if(x>W[k]||x+8-step<W[k])ok=false;
   if(k&&W[k-1]==W[k]&&a[k-1]==a[k]&&((m>>(k-1))&3)==1)ok=false;
  }
  if(!ok)continue;
  for(int k=0;k<step;k++)if(bits(m&L[k])>maxShare[step][k]){ok=false;break;}
  if(!ok)continue;
  L[step]=m;
  auto next=a;
  for(int k=0;k<K;k++)if(m>>k&1)next[k]|=1<<step;
  for(int k=0;k<=step;k++)if(types[order[k]].n==8){
   int p=0,q=0;
   for(int j=0;j<=step;j++)if(j!=k){
    int v=bits(U[j]&U[k])+bits(L[j]&L[k]);
    if(v>p){q=p;p=v;}else q=max(q,v);
   }
   if(p+q>types[order[k]].sum-24||p>types[order[k]].sum-27)ok=false;
  }
  if(ok){
   for(int i=0;i<K&&ok;i++)for(int j=i+1;j<K;j++)if(next[i]&next[j]){
    if(W[i]+W[j]<floorPair)ok=false;
   }
   if(ok&&light(step+1,next))return true;
  }
 }
 return false;
}
vector<int> canon[120][16384];
int group[4096];
// Only the first step+1 column types are read before a deeper call.
bool heavy(int step,Arr a){
 reached=max(reached,step+1);
 if(step==9)return light(0,a);
 auto &c=types[order[step]];
 int zeros=0,ones=0,tie=0;
 for(int j=K;j<18;j++){
  int r=W[j]-bits(a[j]);
  zeros|=(r==0)<<j;
  ones|=(r==9-step)<<j;
  if(j>K&&W[j]==W[j-1]&&a[j-1]==a[j])tie|=1<<(j-1);
 }
 for(int m:canon[group[order[step]]][tie>>K]){
  if((m&zeros)||(m&ones)!=ones||(m&~(m>>1)&tie))continue;
  bool ok=true;
  for(int j=0;j<step;j++){
   auto &v=types[order[j]];
   int lim=min(c.cap,v.cap),used=bits(U[j]&m);
 if(cycleCase){
   if(c.count[1]&&v.count[1]&&bits(U[j]&m&32767)>1){ok=false;break;}
 }
   if(lim<used+minLight[step][j]){ok=false;break;}
   int x=m&~U[j],y=U[j]&~m;
   if(c.n==8&&x)lim=min(lim,c.sum-23-W[31-__builtin_clz(x)]);
   if(v.n==8&&y)lim=min(lim,v.sum-23-W[31-__builtin_clz(y)]);
   maxShare[step][j]=lim-used;
   if(lim-used<minLight[step][j]){ok=false;break;}
  }
  if(!ok)continue;
  Arr next=a;
  int n=0;
  for(int j=K;j<18;j++){
   if((m>>j)&1)next[j]|=1<<step;
   for(int k=K;k<j;k++)
    if(!(next[j]&next[k])&&W[j]+W[k]-bits(next[j])-bits(next[k])<=8-step)n++;
  }
  U[step]=m;
 if(cycleCase){
  int possible=32704;
  int forced=0,owner=0;
  for(int j=0;j<=step;j++){
   if(types[order[j]].count[3]==2)possible&=~U[j];
   if(types[order[j]].count[1]){
    forced|=owner&U[j]&32704;
    owner=U[j];
   }
  }
  if(forced)possible&=forced;
  if(!possible)continue;
 }
  for(int k=0;k<=step&&ok;k++)if(types[order[k]].n==8){
   int p=0,q=0;
   for(int j=0;j<=step;j++)if(j!=k){
    int v=bits(U[j]&U[k])+minLight[max(j,k)][min(j,k)];
    if(v>p){q=p;p=v;}else q=max(q,v);
   }
   if(p+q>types[order[k]].sum-24||p>types[order[k]].sum-27)ok=false;
  }
  if(!ok)continue;
  if(n>=minU&&heavy(step+1,next))return true;
 }
 return false;
}
array<int,10> supply;
int overlap(int a,int b,int v){
 int r=0;
 for(int j=1;j<=v;j++)r+=max(0,types[a].count[j]+types[b].count[j]-supply[j]);
 return r;
}
void pick(int z,int first,array<int,10> need,int total,bool valid){
 if(z==9){
  raw++;
  if(!valid)return;
  passed++;
 if(cycleCase){
  int doubles=0;
  for(int j=0;j<9;j++)doubles+=types[id[j]].count[3]==2;
  if(doubles>5)return;
 }
  int large=0;
  while(large<9 && types[id[large]].n>=7)large++;
  for(int set=1;set<(1<<large);set++)if(bits(set)>=3){
   array<int,10> tot{}; int ub=0,lb=0;
   for(int j=0;j<large;j++)if(set>>j&1){
    for(int l=0;l<j;l++)if(set>>l&1)ub+=min(types[id[l]].cap,types[id[j]].cap);
    for(int t=1;t<=9;t++)tot[t]+=types[id[j]].count[t];
   }
   for(int t=1;t<=9;t++)if(supply[t]){
    int n=supply[t],q=tot[t]/n;
    lb+=n*q*(q-1)/2+(tot[t]%n)*q;
   }
   if(lb>ub)return;
  }

  for(int i=0;i<9;i++)if(types[id[i]].n==8){
   int x=0,y=0,total=0,t=types[id[i]].sum;
   for(int j=0;j<9;j++)if(i!=j){
    int d=overlap(id[i],id[j],9);
    total+=d;
    if(d>=x){y=x;x=d;}else if(d>y)y=d;
   }
   if(total>t-8||x>t-27||x+y>t-24)return;
  }
  copy(id,id+9,order);
  sort(order,order+9,[](int i,int j){
   auto &a=types[i],&b=types[j];
   return make_tuple(-bits(a.big[0]),a.cap,i)<make_tuple(-bits(b.big[0]),b.cap,j);
  });
  Case t;copy(order,order+9,t.begin());work.push_back(t);
  return;
 }
 for(int i=first;i<(int)types.size();i++){
  auto &c=types[i];
  if(c.n*(9-z)<total)break;
  auto r=need;bool ok=true;
  for(int j=1;j<=9;j++){
   r[j]-=c.count[j];
   if(r[j]<0||r[j]>supply[j]*(8-z))ok=false;
  }
  if(!ok)continue;
  bool p=valid;
  for(int j=0;j<z&&p;j++)if(overlap(id[j],i,9)>min(types[id[j]].cap,c.cap))p=false;
  id[z]=i;pick(z+1,i,r,total-c.n,p);
 }
}
int main(int argc,char**argv){
 if(argc!=4)return 2; floorPair=stoi(argv[3]);assert(floorPair==4||floorPair==3);
 weights=argv[1];cycleCase=(weights=="113333444444444555");assert(weights.size()==18&&is_sorted(weights.begin(),weights.end())&&weights[0]>='1');
 K=count_if(weights.begin(),weights.end(),[](char c){return c<'4';});
 assert(K>=3&&K<=10&&weights.back()<='9');
 minU=stoi(argv[2]);
 map<string,vector<int>> H,B;
 for(int j=0;j<18;j++){W[j]=weights[j]-'0';supply[W[j]]++;}
 for(int m=0;m<(1<<K);m++){string t;for(int j=0;j<K;j++)if(m>>j&1)t+=weights[j];B[t].push_back(m);}
 for(int m=0;m<(1<<(18-K));m++){string t;for(int j=0;j<18-K;j++)if(m>>j&1)t+=weights[j+K];H[t].push_back(m<<K);}
 for(auto &l:B)for(auto &h:H){
  string s=l.first+h.first;
  if(s.size()>8)continue;
  Column c;c.w=s;c.n=s.size();bool ok=true;
  for(char v:s){
   c.sum+=v-'0';c.count[v-'0']++;
   int n=accumulate(c.count.begin(),c.count.end(),0);
   if((n==5&&c.sum<16)||(n==6&&c.sum<22))ok=false;
  }
  if(!ok)continue;
 if(cycleCase){
  if(c.count[3]>2)continue;
 }
  if(c.count[1]>1||(floorPair==4&&c.count[1]&&c.count[2]))continue;
  if(c.n>=4 && (s[0]+s[1]+s[2]+s[3]-4*'0'<11))continue;
  if(c.n==8&&c.sum<30)continue;
  if(c.n==7&&c.sum<26)continue;
  c.cap=c.n;
  if(c.n>=7){
   c.cap=-1;
   for(int i=0;i<=c.n;i++){
    int cost=c.sum-i;
    if(c.n==8)cost-=max(s.back()-'0'-1,i<c.n?s[c.n-1-i]-'0':0);
    if(cost>=23)c.cap=i;
   }
  }
  c.small=l.second;c.big=h.second;types.push_back(c);
 }
 sort(types.begin(),types.end(),[](auto&a,auto&b){return make_pair(a.n,a.w)>make_pair(b.n,b.w);});
 auto need=supply;for(int j=1;j<=9;j++)need[j]*=j;
 pick(0,0,need,accumulate(W,W+18,0),true);
 assert(types.size()<4096);
 sort(work.begin(),work.end());
 
 map<vector<int>,int> byClass;
 for(int i=0;i<(int)types.size();i++){
  auto &m=types[i].big;
  if(!byClass.count(m)){
   int n=byClass.size();assert(n<120);byClass[m]=n;
   for(int j=0;j<(1<<(17-K));j++)for(int a:m)if(!(a&~(a>>1)&(j<<K)))canon[n][j].push_back(a);
  }
  group[i]=byClass.at(m);
 }
 long long tested=0;
 int chunks=(work.size()+511)/512;
 int start=0,stop=chunks;

 vector<int> accepted(chunks,-1);
 
 #pragma omp parallel for schedule(dynamic,1) reduction(+:tested,sol)
 for(int chunk=start;chunk<stop;chunk++){
 int nsol=0;
 int end=min((int)work.size(),(chunk+1)*512);
 for(int i=chunk*512;i<end;i++){
  
  copy(work[i].begin(),work[i].end(),order);
  for(int k=0;k<9;k++)for(int j=0;j<k;j++)minLight[k][j]=overlap(order[k],order[j],3);
  reached=0;tested++;
  if(heavy(0,{}))nsol++;
  // Assignments with the same examined prefix fail identically.
  if(reached<9)while(i+1<end&&equal(work[i].begin(),work[i].begin()+reached,work[i+1].begin()))i++;
 }
 sol+=nsol;
 accepted[chunk]=nsol;

 }
 for(int i=start;i<stop;i++)assert(accepted[i]>=0);
 
 cout<<weights<<" "<<raw<<" "<<passed<<" "<<sol<<endl;
}
```

