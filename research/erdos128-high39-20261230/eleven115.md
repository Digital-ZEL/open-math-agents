# Projected column bounds at 115 edges and deficit eleven

Suppose a maximal triangle-free graph on 28 vertices has 115 edges, maximum degree nine and at least sixteen edges in every fourteen vertices. Fix a vertex x of degree nine for which the eighteen rows T outside its closed neighborhood span 40 edges. The nine neighbors of x are owners. A row's support is the set of its adjacent owners and w is its size. Each owner determines a column of rows.

**The deficit below four is exactly ten, and the excess above four is four.** This is a computer-assisted necessary condition. The [deficit-nine exclusion](exclude-nine115.md) left ten and eleven. Applying the [weight bound](six-bound115.md), [weight-four test](four115.md) and [light-row bound](light-nine115.md) leaves the seven deficit-eleven inputs below. All seven fail the support test. Together with the [deficit-ten exclusions](ten-support115.md) this leaves the following six sorted weight lists at this step.

    123333344444444556
    123333344444445555
    222333344444444556
    222333344444445555
    133333334444445555
    223333334444445555

Their weights sum to 66, so the excess is ten minus six. No existence or general solution is claimed.

## Lower bounds inside U

Let L be the k rows of weight below four and U the remaining rows. Denote the numbers of edges inside L and U by p and z. For a row set S write e(S) for its internal edge count and f(S) for e(S) plus its weight sum. Every thirteen rows span at least sixteen edges by adjoining x. The [cost bounds](start115.md) for two through five rows are 3, 6, 11 and 16. In these inputs even the two cheapest weights sum to at least four. Every vertex has at most four neighbors in L because five such neighbors would be independent and cost at most fifteen.

For light weights 2222333, summing the five-row bound over L gives

    15 · 17 + 10p ≥ 21 · 16,

so p ≥ 9. For each of the 21 light pairs, its union with U has thirteen rows. Summing gives

    21z + 6(40 − p − z) + p ≥ 21 · 16,

and hence 15z ≥ 96 + 5p, so z ≥ 10.

For all inputs the driver uses the [crossing calculation](nine115.md). Enumerate the light graph with the cost, degree and triangle constraints. For consecutive equal weights, only allow nondecreasing adjacency histories on the common preceding vertices. Indeed, a labeling minimizing the row-ordered upper triangle among weight-preserving permutations has this property by swapping a reversed pair. For a proposed z, try integer crossing degrees y(i) on L from zero to 9 − w(i) − deg_L(i). Their sum is at most 40 − p − z. For each (k − 5)-subset S of L require

    y(S) ≥ max(0, 16 − z − e(S)),

where y(S) is summed over S. This follows by taking S together with U. In the summed inequality every crossing edge is counted equally often. The minimum feasible z over all graphs is 10 for 2222333, 6 for 223333333 and 8 for 133333333.

## A restriction on single columns from simultaneous neighborhoods

Here take L of weights 2222333 only. There are b = 6, 7 or 8 rows of weight four. For each, its set A of neighbors in L is independent. It meets every four-set of cost eleven in L, since otherwise adjoining this row gives cost fifteen. Enumerate these b neighborhoods as a multiset. For each i-set S in L with i from one through five, require

    sum over A of |A ∩ S| ≤ min(c[i] + e(S), sum over j in S of (9 − w(j))) − d_L(S),

where d_L(S) is the sum of degrees within the light graph and c = (8, 12, 18, 21, 24). This is the [deletion test](four115.md), using an upper bound on all edges from S to U. We omit other tests on the neighborhoods, allowing extra possibilities.

Fix any column and write u, v, r for its numbers of twos, threes and fours. Its light part M is independent. Each of its r fours must have A disjoint from M by triangle freedom. Thus r is at most the number of neighborhoods disjoint from M, counting repetitions. Testing every independent M on each retained light graph and neighborhood multiset gives the following implications.

* If v ≥ 1 then u ≤ 1 and r ≤ 6.
* If v ≥ 2 then r ≤ 3.
* If v ≥ 3 then r = 0.

The numbers of graph and multiset pairs checked before testing M are 98, 26 and 12 for b equal to 6, 7 and 8 respectively, with the stated ordering convention. The C++ helper uses these implications only for light weights 2222333.

## Support test

Apply the [column enumeration](exclude-nine115.md) with pair floor four and the indicated bounds on z. The implications above remove additional column types. The code also checks that each column can reach its required sum of intersections with other columns on the light rows. Each light row of weight j in a column contributes j − 1 such intersections. Sum the actual overlaps already assigned and the upper bounds for the remaining pairs. Reject when the total cannot reach the number of twos plus twice the number of threes in that column. For each pair, the light intersection is also bounded above by summing the smaller of the two multiplicities at each light weight. These bounds use only the fixed assignments of U and the exposed light choices. The search permits all row edges with disjoint supports and needs at least z such pairs within U. In particular the graph of possible row edges must have degree sum at least 80 after each degree is capped at nine minus the weight. A zero in the last field excludes the input even under these relaxations.

| Weights | Lower bound on z | Column multisets | After pairs | Surviving |
|---|---:|---:|---:|---:|
| 222233344444444566 | 10 | 642,709 | 124,158 | 0 |
| 222233344444445556 | 10 | 22,336,757 | 4,499,551 | 0 |
| 222233344444455555 | 10 | 14,810,911 | 5,199,724 | 0 |
| 223333333444444566 | 6 | 76,591 | 3,201 | 0 |
| 223333333444445556 | 6 | 988,439 | 170,843 | 0 |
| 223333333444455555 | 6 | 481,916 | 453,827 | 0 |
| 133333333444455555 | 8 | 192,702 | 192,292 | 0 |

## Reproduction

Use Python 3.10 or newer with assertions enabled and GCC with OpenMP. Save the blocks as `check.py` and `columns.cpp`. The helper is for the stated inputs only. Large runs can take substantial time. An incomplete run is inconclusive.

```sh
g++ -O3 -D_GLIBCXX_ASSERTIONS -std=c++17 -fopenmp columns.cpp -o columns
OMP_NUM_THREADS=2 python3 -B check.py
```

The driver checks the intermediate bounds and prints each weight list, its lower bound on z, the column type multiset count, the count after the pair test and the number admitting a surviving assignment.

```python
from itertools import combinations,combinations_with_replacement as cr
from functools import lru_cache
import subprocess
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

from itertools import combinations_with_replacement as cr
w=(2,2,2,2,3,3,3)
V=set(range(7))
def choices(g,b):
 def e(a):return sum(len(g[i]&a) for i in a)//2
 def f(a):return e(a)+sum(w[i] for i in a)
 sets=[(a,min([0,8,12,18,21,24][j]+e(a),sum(9-w[i] for i in a))-sum(len(g[i]) for i in a)) for j in range(1,6) for a in subsets(V,j)]
 tight=[a for a in subsets(V,4) if f(a)==11]
 M=[m for k in range(5) for m in subsets(V,k) if not e(m) and all(m&a for a in tight)]
 for A in cr(M,b):
  y=[sum(i in a for a in A) for i in range(7)]
  if any(sum(y[i] for i in a)>cap for a,cap in sets):continue
  yield A

for b in (6,7,8):
 seen=0
 for g in graphs(w):
  for A in choices(g,b):
   seen+=1
   for k in range(5):
    for m in subsets(V,k):
     if any(g[i]&m for i in m):continue
     u=sum(i<4 for i in m)
     v=k-u
     r=sum(not a&m for a in A)
     if v:assert u<=1 and r<=6
     if v>=2:assert r<=3
     if v>=3:assert r==0
 print('neighborhoods',b,seen,flush=True)
 assert seen=={6:98,7:26,8:12}[b]
for low,z in [('2222333',10),('223333333',6),('133333333',8)]:
 assert minimum(tuple(map(int,low)),40)==z
 print('bound',low,z,flush=True)

jobs={'222233344444444566': [10, 642709, 124158, 0], '222233344444445556': [10, 22336757, 4499551, 0], '222233344444455555': [10, 14810911, 5199724, 0], '223333333444444566': [6, 76591, 3201, 0], '223333333444445556': [6, 988439, 170843, 0], '223333333444455555': [6, 481916, 453827, 0], '133333333444455555': [8, 192702, 192292, 0]}
assert len(jobs)==7
for word,(z,raw,pairs,left) in jobs.items():
 row=subprocess.check_output(['./columns',word,str(z),'4'],text=True).split()
 assert row==[word,str(raw),str(pairs),'0'] and not left
 print(word,z,*row[1:],flush=True)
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
 int zeros=0,ones=0,tie=0;
 for(int k=0;k<K;k++){
  int r=W[k]-bits(a[k]);
  zeros|=(r==0)<<k;ones|=(r==9-step)<<k;
  if(k&&W[k]==W[k-1]&&a[k-1]==a[k])tie|=1<<(k-1);
 }
 for(int m:types[j].small){
  if((m&zeros)||(m&ones)!=ones||(m&~(m>>1)&tie))continue;
  bool ok=true;
  for(int k=0;k<step;k++)if(bits(m&L[k])>maxShare[step][k]){ok=false;break;}
  if(!ok)continue;
  // The total light overlap of this column is fixed.
  int consumed=0;
  for(int j=0;j<step;j++)consumed+=bits(m&L[j]);
  int req=types[order[step]].count[2]+2*types[order[step]].count[3]-consumed;
  for(int j=step+1;j<9;j++)req-=maxShare[j][step];
  if(req>0)continue;
  L[step]=m;
  for(int i=0;i<step;i++){
   int left=types[order[i]].count[2]+2*types[order[i]].count[3];
   for(int h=0;h<=step;h++)if(i!=h)left-=bits(L[i]&L[h]);
   for(int h=step+1;h<9;h++)left-=maxShare[h][i];
   if(left>0){ok=false;break;}
  }
  if(!ok)continue;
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
 if(step==9){
   // Residual intersection demand of each column with all others.
   for(int i=0;i<9;i++){
    int cap=0;
    for(int j=0;j<9;j++)if(i!=j)cap+=maxShare[max(i,j)][min(i,j)];
    auto &c=types[order[i]];
    if(cap<c.count[2]+2*c.count[3])return false;
   }
   return light(0,a);
 }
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
   int bound=0;
   for(int h=1;h<=3;h++)bound+=min(c.count[h],v.count[h]);
   maxShare[step][j]=min(lim-used,bound);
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
  if(weights.substr(0,7)=="2222333"){
   if(c.count[2]>=2 && c.count[3])continue;
   if(c.count[3]>=3 && c.count[4])continue;
   if(c.count[3]>=2 && c.count[4]>3)continue;
   if(c.count[3] && c.count[4]>6)continue;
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
