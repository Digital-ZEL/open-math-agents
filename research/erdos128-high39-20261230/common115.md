# Common neighborhoods at 115 edges

Suppose G is maximal triangle-free on 28 vertices with maximum degree nine and 115 edges, and every fourteen vertices span at least sixteen edges. Call a vertex of degree nine full. Take any full x. Its nine neighbors are owners. The other eighteen vertices, called rows, span [exactly forty edges](profile.md). The weight of a row is the number of neighbors it shares with x.

**Every nonneighbor of x distinct from x has at most five common neighbors with x. Exactly four have five common neighbors.** In particular any two distinct vertices, one full, have at most five common neighbors.

## Proof

The [deficit-eleven exclusion](eleven115.md) leaves six sorted lists at deficit ten. In two of them the largest weight is six. We test the following inputs with the support checker of that note.

| Weights | Minimum edges used in U | Pair floor | Column multisets | After pairs | Surviving |
|---|---:|---:|---:|---:|---:|
| 123333344444444556 | 10 | 4 | 30,658,680 | 12,304,205 | 0 |
| 222333344444444556 | 10 | 4 | 12,489,021 | 3,423,750 | 0 |

Here U consists of rows of weight at least four. The lower bounds on edges inside U follow directly from the [degree calculation at deficit ten](ten-support115.md), indexed by the weights outside U. The cost of a pair is its weight sum plus its internal edge count. The [cost-three equality argument](start115.md) shows that a pair of cost three forces every weight to be at most five. Hence for these inputs, the pair floor is four even in the presence of a one and a two.

Use the C++ block in [the projected support test](eleven115.md) unchanged with these arguments. Its extra restrictions for light weights 2222333 never activate here. Equal-weight rows may be permuted as before. The intersection count for a weight-one row is zero, and weight-two and weight-three rows contribute one and two respectively. The test asks for at least the stated number of disjoint support pairs inside U. Every actual edge there needs disjoint supports. The final count vanishes for every input in the table.

The lists still possible at this step are

    123333344444445555
    222333344444445555
    133333334444445555
    223333334444445555

Each contains exactly four fives. Adjacent vertices have no common neighbor by triangle freedom. This proves the claim.

## Consequences for adjacent full vertices

If x and y are adjacent and full, write A for the other eight neighbors of x and B for the other eight neighbors of y. In the bipartite graph between A and B, each vertex has degree at most four. Indeed a vertex of A shares x and all its neighbors in B with y. At most four vertices of A attain four, and likewise for B. Thus at most 4·4 + 4·3 = 28 four-cycles contain xy. The [lower bound](full-cycles115.md) is 23.

In fact **at most 27** four-cycles contain xy. Suppose there are 28. Then on each side four vertices have degree four across and four have degree three. Write Z for the remaining ten vertices after removing x, y, A and B. The rows at x are B and Z. The weights on B are 44445555. By the [full-edge identity](full-cycles115.md), Z spans 28 − 18 = 10 edges. Exactly 58 − 28 = 30 edges run from A to Z, and likewise from B to Z.

At x the weights on Z count neighbors in A. Subtracting the B weights from the four lists left after excluding weight six gives the four inputs in the small check below. On Z impose only triangle freedom, at most ten edges and the [cost floors](start115.md) of 3, 6, 11 and 16 on subsets of sizes two through five. For the respective inputs 1233333444, 2223333444, 1333333344 and 2233333344 the labeled graph counts are 0, 0, 0 and 540. In every surviving graph the isolated vertices are precisely the two vertices of weight four. The same calculation at y applies to the very same graph on Z. In particular every vertex of Z sees at least two vertices on each side, and an isolated vertex z of Z sees four on each side.

Let P and Q be the neighbors of z in A and B respectively. No edge joins P to Q. Each member of P has at least three neighbors in the four-set B minus Q, and symmetrically for Q. Every other vertex u of Z must see P or Q because it is nonadjacent to z and maximality gives a common neighbor. If u sees P, triangle freedom allows it at most one neighbor in B minus Q. It has at least two neighbors in B, so it sees Q as well. The reverse implication holds by symmetry. Thus each of the nine other vertices sees at most one member of A minus P. As z sees none, at most nine edges join A minus P to Z.

But the four vertices of P each see x and at least three vertices of B, so each sends at most five edges into Z. This accounts for at most twenty of the thirty edges from A to Z, leaving at least ten for A minus P, a contradiction.

The small check adds vertices in fixed weight order and tries every subset of earlier vertices as neighbors. It rejects triangles, excess edges and violations of the cost floors on sets ending at the new vertex. These tests depend only on the induced graph so far. The counts refer to fixed labeled weights, without dividing by automorphisms.

## Reproduction

Save the C++ block of eleven115.md as columns.cpp. Compile with GCC using `g++ -std=c++17 -O3 -D_GLIBCXX_ASSERTIONS -fopenmp columns.cpp -o columns`. Run this driver with Python 3.10 or newer and assertions enabled. Large runs may take time. Do not count a partial run as an exclusion.

```python
import subprocess
if not __debug__: raise SystemExit('Assertions required')
jobs={'123333344444444556': [10, 4, 30658680, 12304205, 0], '222333344444444556': [10, 4, 12489021, 3423750, 0]}
for word,(z,p,raw,pairs,remaining) in jobs.items():
    result=subprocess.check_output(['./columns',word,str(z),str(p)],text=True).split()
    assert result==[word,str(raw),str(pairs),'0'] and remaining==0
    print(*result,flush=True)
```

Compile the separate small check as `g++ -O3 -std=c++17 small.cpp -o small` and run `./small` with assertions enabled.

```cpp
#include <bits/stdc++.h>
using namespace std;
int wt[10],adj[10],need[1024],sz[1024],ways;
void go(int i,int p){
 if(i==10){
   assert(p==10);
   for(int j=0;j<10;j++)assert((adj[j]==0)==(wt[j]==4));
   assert(wt[0]==2);ways++;return;
 }
 for(int m=0;m<(1<<i);m++){
  if(sz[m]+p>10)continue;
  bool ok=true;
  for(int j=0;j<i;j++)if((m>>j&1)&&(m&adj[j]))ok=false;
  if(!ok)continue;
  for(int s=1;s<(1<<i);s++)if(sz[s]<=4){
    int t=s|(1<<i);
    need[t]=need[s]+wt[i]+sz[s&m];
    if(need[t]<array<int,6>{0,1,3,6,11,16}[sz[t]]){ok=false;break;}
  }
  if(!ok)continue;
  need[1<<i]=wt[i];adj[i]=m;
  for(int j=0;j<i;j++)if(m>>j&1)adj[j]|=1<<i;
  go(i+1,p+sz[m]);
  for(int j=0;j<i;j++)adj[j]&=~(1<<i);
 }
}
int main(){
 for(int i=0;i<1024;i++)sz[i]=__builtin_popcount(i);
 for(string s:{"1233333444","2223333444","1333333344","2233333344"}){
  for(int i=0;i<10;i++)wt[i]=s[i]-48;
  ways=0;go(0,0);assert(ways==(s=="2233333344"?540:0));cout<<s<<" "<<ways<<endl;
 }
}
```
