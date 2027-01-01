# Deficit nine at 115 edges forces three fives

Suppose G is maximal triangle-free with 28 vertices, 115 edges and maximum degree nine. Suppose every fourteen vertices span at least sixteen edges. For a vertex x of degree nine assume the eighteen rows T outside its closed neighborhood span 40 edges. Call the nine neighbors of x owners. The support of a row is its set of adjacent owners. Write w for the row weight, the size of the support.

**If the sum of max(4 − w, 0) is nine then the weights above four are exactly 5, 5, 5.** This restricts the [deficit range](start115.md). It does not settle the case of deficit nine.

## Reduction

Weights are positive by maximality and sum to 115 − 9 − 40 = 66. Relative to a baseline of 72, deficit nine gives excess three. The other alternatives above four are one seven or one five and one six. Suppose one of those alternatives holds.

Use the [small-set bounds](start115.md) at this exact size and residual. For a row set define cost as the sum of weights plus its internal edges. At sizes three, four and five the floors are 6, 11 and 16. Pair costs are at least three. Equality would force all weights to be at most five, so here the pair floor is four. Consequently there is at most one one, and if present it must see all twos. Three such twos would give a four-set of cost ten. The cheapest five weights sum to at least ten by Mantel's theorem.

Write L for the k rows below four and U for the rest. We have 4 ≤ k ≤ 9 by the deficit and the restriction on ones. The driver generates sixteen lists. For each it computes a lower bound z on the edges induced by U. At k equal to four or five use the floors 19 and 16 by adjoining x to thirteen rows and averaging. At k equal to nine the trivial bound zero suffices.

For other k enumerate the triangle-free graphs on L with the small-set floors and maximum degree four. A larger degree gives five independent light neighbors of cost at most fifteen. To justify the symmetry reduction take a labeling minimizing the upper triangle in row order among permutations preserving weights. For consecutive equal weights their adjacency histories on the strictly earlier rows must be lexicographically nondecreasing, since a swap would otherwise reduce the upper triangle.

Try z in increasing order. For each graph try crossing degrees y(i) from L to U bounded by 9 minus weight and light degree. Their sum is at most 40 minus z and the internal edge count in L. For each subset S of k − 5 light rows require

    z + e(S) + y(S) ≥ 16.

Indeed U together with S has thirteen vertices. The sum of the positive lower bounds on y(S) cannot exceed the crossing budget times the number of such sets containing one fixed row. The driver takes the least feasible z across the graphs, using the inequalities even when the candidate crossing degrees would fail other tests.

## Support search

Use the [column tests and assignment algorithm](exclude41.md) with pair floor four. They depend only on the owner independence, maximum degree, maximality, fourteen-set condition and the lower bound z. In particular, independent subsets of four, five and six entries of a column have weight sums at least 11, 16 and 22. For seven entries discount any one other column and require at least 23. For eight entries discount any two and require at least 24. These follow by completing to fourteen vertices with owners. For eight entries with sum t the largest intersection is at most t − 27 since the eight intersections sum to t − 8 and every two sum to at most t − 24. The assignments require z still-possible disjoint pairs in U because adjacent rows have disjoint supports.

In the final graph of disjoint supports use total degree floor **80** for a residual with 40 edges, capping each degree at nine minus its weight. An edge in this graph without a common neighbor must be present by maximality. For every row its support and those of its possible neighbors must cover all owners. Check the thirteen-row floor after deleting five light rows and the small-set cost floors in this graph, which contains every actual edge. No special cycle condition is used.

## Reproduction

Save the two blocks as `check.py` and `columns.cpp`. Compile with GCC and use Python 3.10 or newer with assertions enabled. Run the C++ helper only through the driver on the stated inputs.

```sh
g++ -std=c++17 -O3 -fopenmp columns.cpp -o columns
OMP_NUM_THREADS=2 python3 -B check.py
```

The final line should read `16 3921557 3499525 0`. These counts are the number of lists, column type multisets, those passing the pair test, and those with a surviving assignment. The zero rules out both alternative high-weight multisets.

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

@lru_cache(None)
def minimum(w,R,exception=False):
 n=len(w)
 if n<=5:return {3:22,4:19,5:16}[n]
 answer=46
 for g in graphs(w,exception):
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

totals=[0,0,0]
words=set()
for k in range(4,10):
 for w in cr((1,2,3),k):
  if w.count(1)>1 or (1 in w and w.count(2)>2) or 4*k-sum(w)!=9:continue
  for top in [(7,),(5,6)]:
   v=w+(4,)*(18-k-len(top))+top
   if sum(v[:5])<10:continue
   word=''.join(map(str,v))
   assert word not in words and sum(v)==66
   words.add(word)
   f=minimum(w,40) if k<9 else 0
   row=subprocess.check_output(['./columns',word,str(f),'4'],text=True).split()
   assert len(row)==4 and row[0]==word and int(row[3])==0
   totals=[x+int(y) for x,y in zip(totals,row[1:])]
   print(word,f,*row[1:],flush=True)
print(len(words),*totals)
assert len(words)==16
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
  if(tot<80)return false;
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
 weights=argv[1];assert(weights.size()==18&&is_sorted(weights.begin(),weights.end())&&weights[0]>='1');
 K=count_if(weights.begin(),weights.end(),[](char c){return c<'4';});
 assert(K>=4&&K<=9&&weights.back()<='9');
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

