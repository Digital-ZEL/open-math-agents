# Deficit at most nine at 114 edges

Let G be a maximal triangle-free graph on 28 vertices of maximum degree nine with 114 edges. Suppose every fourteen vertices span at least sixteen edges. Fix a degree-nine vertex x such that the eighteen vertices T outside its closed neighborhood span 40 edges. The nine neighbors of x are the owners. The support of a row in T is its set of adjacent owners. Write w for the support size.

**The total deficit D = Σ max(4−w,0) is at most nine.** In particular the excess above four is at most two, so no row has weight above six. This is a finite computer-assisted reduction. Existence in the 114-edge case remains open.

## Which lists remain?

The weights sum to 114 − 9 − 40 = 65. They are positive by maximality, since each row has a common neighbor with x. Write f(S) for the weight sum plus the number of internal edges on S. We use the following earlier steps under the same hypotheses.

* [Cost bounds](deficit114.md) give f ≥ 4 on pairs and f ≥ 11 on four rows. In particular at most one row has weight one, and a one and a two must be adjacent.
* [The ten bound](ten114.md) gives D ≤ 10.
* [The seven-row exclusion](seven114.md) gives at most six light rows (weight below four) when D = 10.

Suppose D = 10. At least five rows are light since four rows can contribute at most 3 + 2 + 2 + 2. If L is the set of k light rows, its weights sum to 4k − 10. For k = 5 the possibilities are 12223 and 22222. For k = 6 they are 122333 and 222233. Digits denote individual weights. The excess above four is 65 − 72 + 10 = 3, so the higher weights are 7, 56 or 555 with all remaining weights four.

Let U = T outside L. Write p, e and h for the edge counts inside L, inside U and across. Every thirteen rows span at least sixteen edges by adjoining x. In particular for k = 5 we have e ≥ 16. For k = 6, take U and one light row in turn. Summing gives 6e + h ≥ 96. Adjoining all owners to any five light rows gives f ≥ 16, and summing over the six choices gives 70 + 4p ≥ 96. Therefore p ≥ 7 and 5e ≥ 56 + p by p + e + h = 40. This forces **e ≥ 13**.

## Column tests

The rows containing any fixed owner form an independent column of size at most eight. As in the seven-row argument, require that the cheapest four, five and six entries when present total at least 11, 16 and 22 respectively. For six omit the column owner from the nine owners. A one and a two cannot share a column.

For a column A of length seven or eight, write W for its weight sum. For another column B subtract one from each shared entry of A. The cheapest seven adjusted entries must total at least 23 by omitting the two owners from the nine. For a proposed overlap i, subtracting from the i largest entries maximizes this minimum sum. Indeed at length eight one discards the largest adjusted entry, which is minimized this way. This gives an upper bound on the overlap. For an eight-column also require W ≥ 24 plus its two largest intersections with distinct other columns, by taking the whole column and omitting the corresponding three owners.

These inequalities impose useful restrictions before any row assignments. For a column of length m, the sum of its eight intersection sizes with other columns is W − m. At length seven this implies W − 7 ≤ 8(W − 23), giving W ≥ 26. At length eight, group the eight intersections into four pairs to get W − 8 ≤ 4(W − 24), giving W ≥ 30.

## Exhaustive search

Enumerate multisets of nine column types satisfying these single-column tests. The multiplicity of weight v over all columns is exactly v times the number of rows of weight v. For any two columns the overlap forced in each class is at least the positive part of the sum of its two multiplicities minus the number of available rows. Sum over classes and compare with both caps.

For each surviving multiset assign U entries before L entries. Order columns first by decreasing number of U entries, then by increasing cap and a fixed type index. For equal-weight rows sort their membership strings lexicographically, rejecting an inversion only when their earlier bits agree. This loses no case because relabeling such rows preserves the requirements. Enforce row totals and pairwise column caps throughout. For an eight-column the largest adjusted weight is at least the largest unshared U weight if present. Use this to tighten the allowed overlap. At each stage count pairs in U whose prefixes are disjoint and whose remaining combined demand fits the unassigned columns. There must be at least 16 or 13 such pairs respectively. Only then try light entries and apply the eight-column intersection-sum test.

For the final test, let P join every pair of rows with disjoint supports. The graph induced on T is a subgraph of P.

1. The sum over rows of min(degree in P, 9 − w) is at least 80.
2. When k = 6 each set consisting of U and a light row must span at least sixteen edges in P.
3. Each row and its P-neighbors together cover all owners. For a missing owner, maximality supplies a common neighbor in T.
4. A P-edge with no common P-neighbor is forced, since the endpoints share neither an owner nor x as a neighbor. The number of forced incident edges plus the weight is at most nine.
5. For every five rows, their weight sum plus their P-edge count is at least sixteen.

The search sorts the surviving type sequences and groups them into blocks of 512. In the U recursion a failure after reading at most r initial types also excludes following sequences with the identical r-type prefix. The row totals and remaining column count are common to the whole weight list. Pairwise lower bounds used up to that point depend only on the types in that prefix. The code never skips on this basis after reaching the light recursion. Each block starts a fresh search.

## The next deficit

At D = 9 the excess is two. There must be at least four light rows. In fact the weights 1222 cannot occur together at any deficit. The one is adjacent to all three twos by the pair bound. Triangle-freeness then leaves precisely three internal edges, giving four-row cost 7 + 3 = 10, below 11. This also gives a direct exclusion of 12223 above. Four light rows at D = 9 would require exactly 1222, so at least five are needed. With the [earlier limit of eight](light114.md), the remaining light lists to test are

    12233  22223  123333  222333  1333333  2233333  23333333

Each takes upper list 6 or 55. These fourteen weight lists are candidates only. For five light rows e ≥ 16 still holds. For six, the same five-row sum now gives 75 + 4p ≥ 96, so p ≥ 6 and 5e ≥ 56 + p still forces e ≥ 13. For seven, summing over five-row subsets gives 15 · 19 + 10p ≥ 336, hence p ≥ 6. The [sorted-degree argument](seven114.md) for e ≤ 9 would force e + h ≥ 35, contradicting e + h ≤ 34. Thus e ≥ 10 for seven.

## Reproduction

Compile with GCC using `g++ -O3 -std=c++17 -march=native -fopenmp check.cpp -o check`. Run `./check 122333 555` for the largest case. Repeat with the first two fields of each line below. Optional third and fourth arguments select an inclusive start and exclusive end block index. In a split run check that the intervals partition all blocks. Each block reports its index and survivor count on standard error. Count the common type totals only once.

The last three fields give the number of column multisets after the single-column restrictions and incidence totals, the number after the forced-overlap screen, and the number admitting a surviving assignment. These counts are for column multisets, not graphs.

```text
12223 7 2372 2372 0
12223 56 458629 436449 0
12223 555 5013117 2885462 0
22222 7 248 248 0
22222 56 9843 9241 0
22222 555 49979 27587 0
122333 7 11166 10873 0
122333 56 4000840 3213459 0
122333 555 49944730 19727126 0
222233 7 1457 1429 0
222233 56 301290 213464 0
222233 555 3235294 934441 0
```

```cpp
#include <bits/stdc++.h>
using namespace std;
using Arr=array<int,18>;
int bits(int x){return __builtin_popcount(x);}
string weights;
struct Column{
 string w;
 int sum=0,cap=8,n=0;
 array<int,8> count{};
 vector<int> big,small;
};
vector<Column> types;
using Case=array<unsigned short,9>;
vector<Case> work;
int W[18],edge[18],order[9],id[9],U[9],L[9],maxShare[9][9],minLight[9][9];
int K;
int reached=0;
#pragma omp threadprivate(reached,order,U,L,maxShare,minLight,edge)
long long raw,passed,sol;
bool finalcheck(Arr &a){
 int s=0;
 for(int j=0;j<18;j++){
  edge[j]=0;
  for(int k=0;k<18;k++)if((a[k]&a[j])==0)edge[j]|=1<<k;
  s+=min(bits(edge[j]),9-W[j]);
 }
 if(s<80)return false;
 if(K==6)for(int i=0;i<6;i++){
  int t=(4095<<6)|(1<<i),z=0;
  for(int h=0;h<18;h++)if(t>>h&1)z+=bits(t&edge[h]);
  if(z<32)return false;
 }
 for(int i=0;i<18;i++){
  int z=a[i],forced=0;
  for(int j=0;j<18;j++)if(edge[i]>>j&1){
   z|=a[j];
   if(!(edge[i]&edge[j]))forced++;
  }
  if(z!=511||forced+W[i]>9)return false;
 }
 for(int x=0;x<(1<<K);x++)if(bits(x)<=5){
  int cost=0;
  for(int j=0;j<K;j++)if(x>>j&1)cost+=W[j]+bits(edge[j]&x&((1<<j)-1));
  if(cost+4*(5-bits(x))>=16)continue;
  for(int y=0;y<(1<<(18-K));y++)if(bits(y)+bits(x)==5){
   int r=cost;
   for(int j=K;j<18;j++)if(y>>(j-K)&1)r+=W[j]+bits(edge[j]&(x+(y<<K))&((1<<j)-1));
   if(r<16)return false;
  }
 }
 return true;
}
bool light(int step,Arr a){
 if(step==9)return finalcheck(a);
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
   if(p+q>types[order[k]].sum-24)ok=false;
  }
  if(ok&&light(step+1,next))return true;
 }
 return false;
}
vector<int> canon[60][4096];
int group[512];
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
  if(n>=(K==6?13:16)&&heavy(step+1,next))return true;
 }
 return false;
}
array<int,8> supply;
int overlap(int a,int b,int v){
 int r=0;
 for(int j=1;j<=v;j++)r+=max(0,types[a].count[j]+types[b].count[j]-supply[j]);
 return r;
}
void pick(int z,int first,array<int,8> need,int total,bool valid){
 if(z==9){
  raw++;
  if(!valid)return;
  passed++;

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
  for(int j=1;j<=7;j++){
   r[j]-=c.count[j];
   if(r[j]<0||r[j]>supply[j]*(8-z))ok=false;
  }
  if(!ok)continue;
  bool p=valid;
  for(int j=0;j<z&&p;j++)if(overlap(id[j],i,7)>min(types[id[j]].cap,c.cap))p=false;
  id[z]=i;pick(z+1,i,r,total-c.n,p);
 }
}
int main(int argc,char**argv){
 if(argc!=3 && argc!=5)return 2;
 string lo=argv[1],hi=argv[2];K=lo.size();
 if(lo!="122333"&&lo!="222233"&&lo!="12223"&&lo!="22222")return 2;
 if(hi!="7"&&hi!="56"&&hi!="555")return 2;
 weights=lo+string(18-K-hi.size(),'4')+hi;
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
  if(c.count[1]&&c.count[2])continue;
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
 auto need=supply;for(int j=1;j<=7;j++)need[j]*=j;
 pick(0,0,need,65,true);
 assert(types.size()<512);
 sort(work.begin(),work.end());
 cerr<<"types "<<types.size()<<" "<<raw<<" "<<passed<<endl;
 map<vector<int>,int> byClass;
 for(int i=0;i<(int)types.size();i++){
  auto &m=types[i].big;
  if(!byClass.count(m)){
   int n=byClass.size();assert(n<60);byClass[m]=n;
   for(int j=0;j<(1<<(17-K));j++)for(int a:m)if(!(a&~(a>>1)&(j<<K)))canon[n][j].push_back(a);
  }
  group[i]=byClass.at(m);
 }
 long long tested=0;
 int chunks=(work.size()+511)/512;
 int start=0,stop=chunks;
 if(argc==5){start=stoi(argv[3]);stop=stoi(argv[4]);}
 if(start<0||start>=stop||stop>chunks)return 2;
 vector<int> accepted(chunks,-1);
 cerr<<"chunks "<<chunks<<endl;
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
 #pragma omp critical
 { cerr<<chunk<<" "<<nsol<<'\n'; }
 }
 for(int i=start;i<stop;i++)assert(accepted[i]>=0);
 cerr<<"tried "<<tested<<endl;
 cout<<lo<<" "<<hi<<" "<<raw<<" "<<passed<<" "<<sol<<endl;
}
```
