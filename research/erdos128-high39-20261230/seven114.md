# At most six light rows at deficit ten and 114 edges

Let G be a maximal triangle-free graph on 28 vertices with maximum degree nine and 114 edges. Suppose every 14 vertices span at least 16 edges. Fix a vertex x of degree nine such that the 18 vertices T outside its closed neighborhood span 40 edges. Call the nine neighbors of x owners. A row in T has support equal to its set of adjacent owners, and weight equal to its support size. A light row has weight below four.

**If the sum of the positive shortfalls below four is ten, at most six rows are light.** The [preceding reduction](support114.md) gives at most seven. This computer-assisted step excludes seven. Other deficits and the general order-28 problem remain open.

## A ten-edge lower bound

Suppose L consists of seven light rows and put U = T minus L. The owner set is independent. Every weight is positive by maximality, since each row must have a common neighbor with x. The seven light weights sum to 18, hence they are 1233333 or 2223333, with one digit per row. All weights sum to 114 − 40 − 9 = 65. Thus the excess above four is three. The eleven rows in U have higher weights 7, 56 or 555 and the other weights are four.

Write p, e and h for the numbers of edges inside L, inside U and across, respectively. Five light rows together with all owners give a weight sum plus internal edge count of at least 16. Summing over all 21 choices gives

    336 ≤ 15 · 18 + 10p,

so p ≥ 7. Order the seven degrees into U as a ≤ b ≤ c ≤ d ≤ f ≤ g ≤ j. For any two light rows, adjoining x to those rows and U gives 14 vertices. Consequently e + a + b + 1 ≥ 16. Among the first three rows some pair is nonadjacent, hence e + b + c ≥ 16.

If e ≤ 9 then b + c ≥ 7, so c ≥ 4. Consequently e + h ≥ (e + a + b) + 5c ≥ 15 + 20 = 35, contrary to e + h = 40 − p ≤ 33. Therefore **e ≥ 10**.

The following Lean 4.19.0 check covers just the numerical implication. The disjunction records the three possible nonedges.

```lean
example : ∀ p e h a b c d f g j : Nat, p + e + h = 40 →
  336 ≤ 270 + 10 * p →
  h = a + b + c + d + f + g + j →
  a ≤ b →
  b ≤ c →
  c ≤ d →
  d ≤ f →
  f ≤ g →
  g ≤ j →
  16 ≤ e + a + b + 1 →
  (16 ≤ e + a + b ∨ 16 ≤ e + a + c ∨ 16 ≤ e + b + c) →
  10 ≤ e := by
  intros
  omega
```

## A finite support test

Each owner column consists of at most eight independent rows. For k of these rows, 5 ≤ k ≤ 8, take all owners except k − 5 of them. The sum of weights less the omitted incidences is at least 16. In particular the five and six smallest weights in a sufficiently long column must sum to at least 16 and 22, respectively. For six, omit the column owner.

For a pair of columns A and B, subtract one from each entry of A shared with B. If A has at least seven entries, its seven smallest adjusted weights sum to at least 23 by omitting both owners. We use this in two ways.

* Try all choices of shared entries in A to bound its intersection size. For each weight add the two multiplicities in A and B and subtract the available number of rows of that weight, taking zero if negative. Sum these forced overlaps and compare with both caps.
* Once the U entries are assigned, a column of size seven has intersection at most its total weight minus 23. At size eight subtract also a lower bound for the largest adjusted weight. Use the maximum of the original largest weight less one and the largest weight of an unshared U entry, taking zero for an empty set. Subtract the known overlap in U to bound the overlap still allowed in L. This implements a necessary version of the test.

At size eight also subtract the two largest intersections with distinct other columns from the original total weight. At least 24 must remain by omitting the three owners.

Enumerate multisets of nine column weight lists. A weight v with n rows requires vn occurrences. Assign the U entries, then the L entries. Equal-weight rows can be given decreasing lexicographic membership strings without loss, since the problem is invariant under their permutation. Adjacent equal prefixes are recorded by tie bits. The initial masks 60 and 59 tie exactly the equal neighbors in the two light lists. The integer keys encode multiplicities separately within each fixed weight list. Sorting columns by decreasing U size changes only the search order.

Every edge in T needs disjoint supports. During the U search, start with 55 pairs and subtract a pair the first time it shares a column. Among the remaining pairs, discount those whose remaining support sizes together exceed the number of unassigned columns. At least ten possible pairs must remain.

Let P join every pair of disjoint supports on T. Every actual edge of T belongs to P. Apply these final filters.

1. Every row and its P-neighbors together cover all owners. A missing owner must have a common neighbor with the row, necessarily in T.
2. The sum over rows of the smaller of the P-degree and nine minus the weight is at least 80, twice the required edge count in T.
3. U together with any two light rows spans at least 16 edges in P, by adjoining x.
4. Any P-edge with no common P-neighbor is forced by maximality, since it has no common owner and neither endpoint sees x. Forced degree plus weight is at most nine.
5. Every five rows have weight sum plus P-edge count at least 16.

## Reproduction

Compile the C++17 code below with GCC and optimization. Without arguments it runs all six cases. Each line gives the smallest weight, the weights above four, the number of column multisets after the five- and six-entry tests, the number after the pairwise cap screen, and the number admitting a surviving assignment. These are counts of multisets of column types.

For parallel runs, pass the first two fields, a zero-based part number and the number of parts. For instance, run the case 1 555 with parts 0 through 11 and a final argument of 12. The code partitions the second count by index modulo the number of parts. Check every part, keep the common first two counts once, and sum only the final field. Across the six cases the pairwise screen retains 3,845,751 of 17,030,323 column multisets. None survives the complete search.

```text
1 7 4696 3804 0
1 56 703862 432882 0
1 555 11882135 2670361 0
2 7 1877 1476 0
2 56 225856 118812 0
2 555 4211897 618416 0
```

```cpp
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
#include <string>
#include <cstdlib>
using namespace std;
using Vec=array<int,8>;
struct Type {Vec c; int size,cap;};
Vec freq; int lowWeight; int wt[7];
int pop(int a){return __builtin_popcount(a);}
vector<Type> pool;
Type col[9];
int minsum(const vector<int>& a,int k){
 auto s=a;sort(s.begin(),s.end());int t=0;
 for(int i=0;i<k;i++)t+=s[i];
 return t;
}
void types(Vec c,int j){
 if(j<=7){
  for(int n=0;n<=freq[j];n++){c[j]=n;types(c,j+1);}
  return;
 }
 vector<int> a;
 for(int v=1;v<=7;v++)for(int x=0;x<c[v];x++)a.push_back(v);
 int m=a.size();
 if(m>8||(m>=5&&minsum(a,5)<16)||(m>=6&&minsum(a,6)<22))return;
 int cap=m;
 if(m>=7){
  cap=-1;
  for(int mask=0;mask<(1<<m);mask++){
   auto b=a;
   for(int k=0;k<m;k++)b[k]-=mask>>k&1;
   if(minsum(b,7)>=23)cap=max(cap,pop(mask));
  }
 }
 pool.push_back({c,m,cap});
}
int sets[9],choice[9],same[10],last[11],block[11],power[11];
vector<int> options[2048];
long long layouts,pairpass,survive;
int light[9],need[8],budget[9][9],totalW[9],lt[9],upper[9][9],worst[9];
vector<int> patterns[128],sortedU[256][1024];

int nth=1,part=0;
// Injective codes for count vectors within each fixed weight list.
int code(int m){
 int t=0;
 for(int j=0;j<7;j++)if(m>>j&1)t+=wt[j]==1?1:wt[j]==2?2:8;
 return t;
}
int sumW(Type a){
 int z=0;for(int j=1;j<=7;j++)z+=a.c[j]*j;return z;
}
int key(Type a){return a.c[4]+16*a.c[5]+64*a.c[6]+128*a.c[7];}
// Upper bound on intersection from the seven-entry test.
int ub(int a,int m){
 if(col[a].size<7)return 8;
 int z=totalW[a]-23;
 if(col[a].size==8){
  int top=0;
  for(int j=10;j>=0;j--)if(m>>j&1){top=power[j];break;}
  z-=max(worst[a]-1,top);
 }
 return z;
}

// Construct the graph of all pairs with disjoint supports.
bool possible(){
 int a[18]={},deg[18]={};
 for(int i=0;i<9;i++)for(int j=0;j<18;j++)if((light[i]+128*sets[i])>>j&1)a[j]|=1<<i;
 int g[18]={};
 for(int i=0;i<18;i++){
  int cover=a[i];
  for(int j=0;j<18;j++)if(!(a[i]&a[j])){
   cover|=a[j];g[i]|=1<<j;
  }
  if(cover!=511)return false;
 }
 int degreeSum=0;
 for(int j=0;j<18;j++)degreeSum+=min(9-pop(a[j]),pop(g[j]));
 if(degreeSum<80)return false;
 for(int mask=0;mask<128;mask++)if(pop(mask)==2){
  int all=mask|(((1<<11)-1)<<7),z=0;
  for(int j=0;j<18;j++)if(all>>j&1)z+=pop(g[j]&all);
  if(z<32)return false;
 }
 for(int i=0;i<18;i++)for(int j=0;j<i;j++)if(!(a[i]&a[j])&&!(g[i]&g[j]))deg[i]++,deg[j]++;
 for(int i=0;i<18;i++)if(deg[i]+pop(a[i])>9)return false;
 for(int i=0;i<9;i++)if(col[i].size==8){
  int z=0,x=0,y=0;
  for(int v=1;v<=7;v++)z+=v*col[i].c[v];
  for(int j=0;j<9;j++)if(i!=j){
   int q=pop(sets[i]&sets[j])+pop(light[i]&light[j]);
   if(q>x){y=x;x=q;}else y=max(y,q);
  }
  if(z<24+x+y)return false;
 }
 for(int i=0;i<18;i++)for(int j=i+1;j<18;j++)for(int k=j+1;k<18;k++)
 for(int l=k+1;l<18;l++)for(int r=l+1;r<18;r++){
  int s=(1<<i)|(1<<j)|(1<<k)|(1<<l)|(1<<r),cost=0;
  for(int u:{i,j,k,l,r})cost+=pop(a[u])+pop(g[u]&s&((1<<u)-1));
  if(cost<16)return false;
 }
 return true;
}
// Finish by assigning light columns. Tie bits mark identical histories.
bool complete(int i,int tie){
 if(i==9){return possible();}
 int required=0,excluded=0;
 for(int j=0;j<7;j++){
  if(need[j]==9-i)required|=1<<j;
  if(!need[j])excluded|=1<<j;
 }
 for(int m:patterns[lt[i]]){
  if(((m>>1)&~m&tie)||(m&excluded)||(m&required)!=required)continue;
  bool ok=true;
  for(int j=0;j<i;j++)if(pop(m&light[j])>budget[i][j]){ok=false;break;}
  if(!ok)continue;
  light[i]=m;
  for(int j=0;j<7;j++)need[j]-=(m>>j)&1;
  if(complete(i+1,tie&~(m^(m>>1))))return true;
  for(int j=0;j<7;j++)need[j]+=(m>>j)&1;
 }
 return false;
}
// Track pairs still disjoint after the first i columns.
bool fillU(int i,int pairs){
 if(i==9){for(int j=0;j<7;j++)need[j]=wt[j];return complete(0,lowWeight==1?60:59);}
 int must=0,none=0;
 for(int j=0;j<11;j++){
  int b=1<<j;
  if(!last[j])none|=b;
  if(last[j]==9-i)must|=b;
 }
 for(int m:sortedU[choice[i]][same[i]]){
  if((m&none)||(m&must)!=must||((m>>1)&~m&same[i]))continue;
  bool ok=true;
  for(int j=0;j<i;j++){
   int r=pop(sets[j]&m);
   if(r>upper[i][j]){ok=false;break;}
   budget[i][j]=min(ub(i,m&~sets[j]),ub(j,sets[j]&~m))-r;
   if(budget[i][j]<min(col[i].cap,col[j].cap)-upper[i][j]){ok=false;break;}
  }
  if(!ok)continue;
  int p=pairs,save[11];
  for(int j=0;j<11;j++)if(m>>j&1){
   p-=pop(m&~block[j]&((1<<j)-1));
   save[j]=block[j];block[j]|=m;last[j]--;
  }
  int forced=0;
  for(int j=0;j<11;j++)for(int k=0;k<j;k++)
   if(!(block[j]>>k&1)&&last[j]+last[k]>8-i)forced++;
  same[i+1]=same[i]&~(m^(m>>1));sets[i]=m;
  if(p-forced>=10&&fillU(i+1,p))return true;
  for(int j=0;j<11;j++)if(m>>j&1){last[j]++;block[j]=save[j];}
 }
 return false;
}
// Enumerate column multisets with prescribed incidence totals.
void visit(int k,int low,Vec left,int total,bool ok){
 if(k==9){
  if(total)return;
  layouts++;
  if(!ok)return;
  pairpass++;
  if((pairpass-1)%nth!=part)return;

  Type old[9];copy(col,col+9,old);
  stable_sort(col,col+9,[](Type a,Type b){
   int x=a.size-a.c[1]-a.c[2]-a.c[3],y=b.size-b.c[1]-b.c[2]-b.c[3];
   return x!=y?x>y:a.cap<b.cap;
  });
  for(int i=0;i<9;i++){
   auto &v=col[i].c;totalW[i]=sumW(col[i]);choice[i]=key(col[i]);
   lt[i]=v[1]+2*v[2]+8*v[3];worst[i]=0;
   for(int k=1;k<=7;k++)if(v[k])worst[i]=k;
   for(int j=0;j<i;j++){
    int u=min(col[i].cap,col[j].cap);
    for(int k=1;k<=3;k++)u-=max(0,v[k]+col[j].c[k]-freq[k]);
    upper[i][j]=u;
   }
  }
  for(int j=0;j<11;j++){last[j]=power[j];block[j]=0;}

  if(fillU(0,55))survive++;
  copy(old,old+9,col);
  return;
 }
 for(int i=low;i<(int)pool.size();i++){
  auto a=pool[i];
  if((9-k)*a.size<total)break;
  bool valid=true;
  Vec r=left;
  for(int v=1;v<=7;v++){
   r[v]-=a.c[v];
   if(r[v]<0||r[v]>(8-k)*freq[v])valid=false;
  }
  if(!valid)continue;
  bool fine=ok;
  for(int j=0;j<k&&fine;j++){
   int overlap=0;
   for(int v=1;v<=7;v++)overlap+=max(0,a.c[v]+col[j].c[v]-freq[v]);
   if(overlap>min(a.cap,col[j].cap))fine=false;
  }
  col[k]=a;
  visit(k+1,i,r,total-a.size,fine);
 }
}
int main(int argc,char**argv){
 // The two lists are 1233333 and 2223333. Optional arguments select a batch.
 if(argc!=1&&argc!=5)return 2;
 if(argc==5){
  part=atoi(argv[3]);nth=atoi(argv[4]);
  if(nth<=0||part<0||part>=nth)return 2;
  if(string(argv[1])!="1"&&string(argv[1])!="2")return 2;
  if(string(argv[2])!="7"&&string(argv[2])!="56"&&string(argv[2])!="555")return 2;
 }
 for(lowWeight=1;lowWeight<=2;lowWeight++) for(string high:{"7","56","555"}){
  if(argc>1&&(lowWeight!=atoi(argv[1])||high!=argv[2]))continue;
  freq={};freq[1]=2-lowWeight;freq[2]=2*lowWeight-1;freq[3]=7-freq[1]-freq[2];freq[4]=11-high.size();
  for(int j=0;j<7;j++)wt[j]=j<freq[1]?1:j<freq[1]+freq[2]?2:3;
  for(char v:high)freq[v-'0']++;
  pool.clear();types({},1);
  stable_sort(pool.begin(),pool.end(),[](Type a,Type b){return a.size>b.size;});
  int n=0;Vec left{};
  for(int v=1;v<=7;v++){
   left[v]=freq[v]*v;
   if(v>=4)for(int j=0;j<freq[v];j++)power[n++]=v;
  }
  for(auto &v:options)v.clear();
  for(int m=0;m<2048;m++){
   int z=0;
   for(int j=0;j<11;j++)if(m>>j&1)
    z+=power[j]==4?1:power[j]==5?16:power[j]==6?64:128;
   options[z].push_back(m);
  }
  same[0]=0;
  for(int j=0;j<10;j++)if(power[j]==power[j+1])same[0]|=1<<j;

  for(auto &v:patterns)v.clear();
  for(int m=0;m<128;m++)patterns[code(m)].push_back(m);
  for(int h=0;h<256;h++)for(int r=0;r<1024;r++){
   sortedU[h][r].clear();
   for(int m:options[h])if(!((m>>1)&~m&r))sortedU[h][r].push_back(m);
  }
  layouts=pairpass=survive=0;
  visit(0,0,left,65,true);
  cout<<lowWeight<<" "<<high<<" "<<layouts<<" "<<pairpass<<" "<<survive<<endl;
 }
}
```
