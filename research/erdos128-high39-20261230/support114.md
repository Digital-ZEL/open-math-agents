# At deficit ten, at most seven light rows at 114 edges

Let G be a maximal triangle-free graph on 28 vertices with maximum degree nine and 114 edges. Assume every 14 vertices span at least 16 edges. Fix a degree-nine vertex x leaving 40 edges on the 18 vertices T outside its closed neighborhood. Call the nine neighbors of x owners. A row in T has support equal to its set of adjacent owners and weight w equal to the size of its support. Call a row light if w < 4.

**If the total shortfall below four is exactly ten, there are at most seven light rows.** This computer-assisted reduction leaves the full order-28 question open. It makes no claim about eight light rows at a smaller deficit.

## Reduction to six lists

By [the light-row bound](light114.md) it suffices to exclude eight light rows. Write L for these rows and U for the other ten. Every weight is positive since a nonneighbor of x must share a neighbor with x by maximality. The light weights are 13333333 or 22333333. The weight total is 114 − 9 − 40 = 65, so the excess above four is three. The higher weights are 7, 56 or 555, with all other rows of U of weight four.

Use the [eight-row enumeration](eight114.md). At least eight edges inside U are required in the first light list, and at least seven in the second. Since every actual edge joins rows with disjoint supports, at least that many disjoint pairs in U are necessary. We do not fix any edges between L and U.

## Counting supports

A column is the set of rows containing one particular owner. Its size is at most eight by the degree bound at that owner. It is independent. For any k rows in one column, with 5 ≤ k ≤ 8, add 14 − k owners. The weight sum on the k rows minus incidences with the omitted k − 5 owners must be at least 16. In particular the following tests hold.

* The five and six smallest weights must sum to at least 16 and 22 respectively whenever the column is long enough. For six omit its owner.
* For any second column, subtract one from every shared entry. The seven smallest adjusted values must sum to at least 23 whenever there are seven entries. Here we omit the two owners. For a column of size eight this amounts to dropping the largest adjusted entry.
* At size eight the total weight minus the two largest intersections with distinct other columns must be at least 24. Omit those two owners and the column owner.

First enumerate multisets of nine column weight lists. The total multiplicity of weight v must equal v times the number of rows of that weight. A column of size at least seven has an intersection cap obtained by trying all choices of the shared entries in the second test. Two columns containing a and b rows of a given weight must share at least max(0,a+b−n) of those rows, where n is the available number. Sum this lower bound over the weights and compare with both caps.

Assign memberships first on U, then on L. Rows with the same weight may be put in decreasing lexicographic order of their membership strings. A tie is broken only when two equal prefixes receive different bits. Require that every remaining row sum fits the number of columns left. A pair in U that already overlaps or whose remaining sums together exceed the remaining column count cannot end disjoint. Reject when too few pairs remain possible. On assigning L, check the actual intersections and the seven-entry test in both directions for columns of size at least seven. The shorter columns are assigned last. Omitting a test against a shorter column only weakens the filter.

Finally let P be the graph of all disjoint-support pairs on T. It contains the actual induced graph. Apply three further necessary tests.

1. For each row, its support together with the supports of its P-neighbors covers all nine owners. For any missing owner, maximality supplies a common neighbor, which must be in T.
2. A pair in P with no common P-neighbor must be an edge. It has no common owner and neither row sees x. Thus the number of such forced incident edges plus the row weight is at most nine.
3. Each five-set in T has weight sum plus its edge count in P at least 16, by adjoining all owners.

## Reproduction

Compile the block as C++17 with optimization and run without input. The first two columns encode the smallest weight and the list above four. The remaining columns count column multisets after the five- and six-entry tests, those passing the pairwise lower-bound test, and those admitting any surviving assignment. Counts refer to column types, not graphs.

```text
1 7 31 25 0
1 56 2170 1001 0
1 555 107767 16010 0
2 7 10 7 0
2 56 2857 515 0
2 555 181820 7628 0
```

```cpp
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
#include <string>
using namespace std;
using Vec=array<int,8>;
struct Type {Vec c; int size,cap;};
Vec freq; int lowWeight;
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
int sets[9],choice[9],same[10],last[10],block[10],power[10];
vector<int> options[1024];
long long layouts,pairpass,survive;
int light[9],need[8];
// Construct the graph of all pairs with disjoint supports.
bool possible(){
 int a[18]={},deg[18]={};
 for(int i=0;i<9;i++)for(int j=0;j<18;j++)if((light[i]+256*sets[i])>>j&1)a[j]|=1<<i;
 int g[18]={};
 for(int i=0;i<18;i++){
  int cover=a[i];
  for(int j=0;j<18;j++)if(!(a[i]&a[j])){
   cover|=a[j];g[i]|=1<<j;
  }
  if(cover!=511)return false;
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
 if(i==9)return possible();
 for(int m=0;m<256;m++){
  if(((m>>1)&~m&tie)||pop(m&((1<<lowWeight)-1))!=col[i].c[lowWeight]||pop(m>>lowWeight)!=col[i].c[3])continue;
  bool ok=true;
  for(int j=0;j<8;j++){
   int r=need[j]-((m>>j)&1);
   if(r<0||r>8-i)ok=false;
  }
  for(int j=0;j<i;j++)if(pop(m&light[j])+pop(sets[i]&sets[j])>min(col[i].cap,col[j].cap))ok=false;
  if(!ok)continue;
  light[i]=m;
  for(int j=0;j<i;j++)if(col[i].size>=7){
   int common=pop(m&light[j])+pop(sets[i]&sets[j]);
   for(int q:{i,j}){
    int z=0;
    for(int v=1;v<=7;v++)z+=v*col[q].c[v];
    if(col[q].size==8){
     int u=q==i?j:i,top=0;
     for(int k=0;k<10;k++)if(sets[q]>>k&1)top=max(top,power[k]-((sets[u]>>k)&1));
     for(int k=0;k<8;k++)if(light[q]>>k&1)top=max(top,(k<lowWeight?lowWeight:3)-((light[u]>>k)&1));
     z-=top;
    }
    if(z-common<23)ok=false;
   }
  }
  if(!ok)continue;
  for(int j=0;j<8;j++)need[j]-=(m>>j)&1;
  if(complete(i+1,tie&~(m^(m>>1))))return true;
  for(int j=0;j<8;j++)need[j]+=(m>>j)&1;
 }
 return false;
}
// Track pairs still disjoint after the first i columns.
bool fillU(int i,int pairs){
 if(i==9){for(int j=0;j<8;j++)need[j]=j<lowWeight?lowWeight:3;return complete(0,127^(1<<(lowWeight-1)));}
 int must=0,none=0;
 for(int j=0;j<10;j++){
  int b=1<<j;
  if(!last[j])none|=b;
  if(last[j]==9-i)must|=b;
 }
 for(int m:options[choice[i]]){
  if((m&none)||(m&must)!=must||((m>>1)&~m&same[i]))continue;
  bool ok=true;
  for(int j=0;j<i;j++)
   if(pop(sets[j]&m)+max(0,col[i].c[lowWeight]+col[j].c[lowWeight]-freq[lowWeight])+max(0,col[i].c[3]+col[j].c[3]-freq[3])>min(col[i].cap,col[j].cap))ok=false;
  if(!ok)continue;
  int p=pairs,save[10];
  for(int j=0;j<10;j++)if(m>>j&1){
   p-=pop(m&~block[j]&((1<<j)-1));
   save[j]=block[j];block[j]|=m;last[j]--;
  }
  int forced=0;
  for(int j=0;j<10;j++)for(int k=0;k<j;k++)
   if(!(block[j]>>k&1)&&last[j]+last[k]>8-i)forced++;
  same[i+1]=same[i]&~(m^(m>>1));sets[i]=m;
  if(p-forced>=9-lowWeight&&fillU(i+1,p))return true;
  for(int j=0;j<10;j++)if(m>>j&1){last[j]++;block[j]=save[j];}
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
  for(int i=0;i<9;i++)choice[i]=col[i].c[4]+16*col[i].c[5]+64*col[i].c[6]+128*col[i].c[7];
  for(int j=0;j<10;j++){last[j]=power[j];block[j]=0;}
  if(fillU(0,45)){
   survive++;

  }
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
int main(){
 // lowWeight is both the value and multiplicity of the smallest weight.
 for(lowWeight=1;lowWeight<=2;lowWeight++) for(string high:{"7","56","555"}){
  freq={};freq[lowWeight]=lowWeight;freq[3]=8-lowWeight;freq[4]=10-high.size();
  for(char v:high)freq[v-'0']++;
  pool.clear();types({},1);
  stable_sort(pool.begin(),pool.end(),[](Type a,Type b){return a.size>b.size;});
  int n=0;Vec left{};
  for(int v=1;v<=7;v++){
   left[v]=freq[v]*v;
   if(v>=4)for(int j=0;j<freq[v];j++)power[n++]=v;
  }
  for(auto &v:options)v.clear();
  for(int m=0;m<1024;m++){int key=0;for(int j=0;j<10;j++)if(m>>j&1)key+=power[j]==4?1:power[j]==5?16:power[j]==6?64:128;options[key].push_back(m);}
  same[0]=0;
  for(int j=0;j<9;j++)if(power[j]==power[j+1])same[0]|=1<<j;
  layouts=pairpass=survive=0;
  visit(0,0,left,65,true);
  cout<<lowWeight<<" "<<high<<" "<<layouts<<" "<<pairpass<<" "<<survive<<endl;
 }
}
```
