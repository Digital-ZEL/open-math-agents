# Deficit nine is impossible at 115 edges

Let G be a maximal triangle-free graph on 28 vertices with 115 edges and maximum degree nine. Assume every fourteen vertices span at least sixteen edges. Fix a vertex x of degree nine and assume the eighteen rows T outside its closed neighborhood span 40 edges. The owners are the nine neighbors of x. Let w(i) count the owners adjacent to row i.

**The deficit D = Σ max(4 − w(i), 0) belongs to {10, 11}.** Equivalently the excess above four belongs to {4, 5}, since the weights sum to 66. This is a computer-assisted necessary condition. The 115-edge case remains open.

## The remaining lists

The [initial bounds](start115.md) give 9 ≤ D ≤ 11. At D = 9 the [first enumeration](nine115.md) forces the weights above four to be 5, 5, 5. Suppose this happens. We check only this remaining possibility.

Weights are positive by maximality. For a set of rows its cost is its weight sum plus its internal edge count. By the [small-set argument](start115.md) the cost floors for two through five rows are 3, 6, 11, 16. In particular the cheapest five weights sum to at least ten by Mantel's theorem. Two ones must be adjacent and three are impossible. If a pair costs three, each outside row has weight plus number of neighbors in the pair equal to four or five. Thus two ones preclude any two, since a common neighbor would form a triangle.

Write L for the k rows of weight below four and U for the other rows. The nine units of deficit imply 3 ≤ k ≤ 9. Generating the sorted lists with the above conditions gives ten lists. We separate two cases.

* If every pair costs at least four then there is at most one one. It must see every two. Three such twos are independent and with the one would have cost ten, so at most two occur in its presence.
* Otherwise choose a pair of cost three. It consists of two ones or a one and a nonadjacent two. In the latter case every other two sees both endpoints by the outside cost condition. Thus the chosen two can be put first among the twos in the light graph search.

There are eight ordinary and four exceptional inputs. Two lists need both checks. In the exceptional case the support search only imposes pair floor three, without designating the pair.

## Internal edge bound

We use the [crossing argument](nine115.md) with the following details. Write z = e(U). When k is four or five use respectively 19 or 16, since any thirteen rows with x require sixteen edges and averaging this over thirteen-subsets of fourteen rows gives at least 19. No generated list has k below four.

For k > 5 enumerate triangle-free graphs on L satisfying the cost floors. Five light neighbors of a row would be independent and cost at most fifteen, so the maximum light degree is four. In the exceptional case put the designated pair first and check outside costs only on L. For consecutive equal weights require nondecreasing adjacency histories on the common earlier rows. Minimizing the upper triangle in row order enforces this because a reversed pair can be swapped to decrease it. The distinguished two already has the strictly smaller first bit when other twos occur.

For each light graph with p edges try increasing z. A row i in L sends at most 9 − w(i) − deg_L(i) edges to U. Let y(i) be this crossing count. Require Σ y(i) ≤ 40 − p − z and for every (k − 5)-set S in L require

    y(S) ≥ max(0, 16 − z − e(S)).

Indeed S together with U has thirteen rows. Summing counts each crossing edge the same number of times. The driver checks that sum bound first, then tries individual counts. Taking the minimum feasible z over all light graphs gives a lower bound. The resulting bounds for k from four through nine are 19, 16, 13, 10, 6, 2 in both branches where applicable.

## Support check

Use exactly the C++ search from [the first enumeration](nine115.md), including its degree sum threshold of 80. The [column bounds](exclude41.md) concern independent rows adjacent to a common owner. In particular the seven-row discount holds for every seven rows of an eight-row column as well. The type search counts a multiset of nine columns once per input, respecting the required multiplicity of each weight. The pair test compares forced intersections by weight with the column intersection caps. Further tests include the convex lower bound on summed intersections for subsets of large columns, obtained by distributing each weight class's incidences as evenly as possible.

Rows of equal weight may be sorted by their support bits in the chosen column order. While assigning U retain at least z pairs of rows that can still have disjoint supports. Then assign L and check the graph of all disjoint pairs. It contains every actual row edge, so its edge counts and capped degrees must be large enough. For a disjoint pair with no common neighbor in this graph the edge is forced by maximality. Search prefixes are reused only if the failed search never read a later column type during assignment.

## Reproduction

Save the blocks as `check.py` and `columns.cpp`. Use GCC with OpenMP and Python 3.10 or later with assertions enabled. Allow time for all twelve inputs to complete.

```sh
g++ -std=c++17 -D_GLIBCXX_ASSERTIONS -O3 -fopenmp columns.cpp -o columns
OMP_NUM_THREADS=2 python3 -B check.py
```

Each row gives the sorted weights, lower bound on z, pair floor, type multisets, those passing the pair test and those admitting a surviving assignment. The final line is `total 92218501 48866437 0`. These counts are summed over inputs and may overlap between branches. The zero excludes all ten lists.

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
def domain():
 for k in range(3,10):
  for low in cr([1,2,3],k):
   if 4*k-sum(low)!=9 or low.count(1)>2:continue
   w=low+(4,)*(15-k)+(5,)*3
   if sum(w[:5])<10:continue
   if low.count(1)==2 and 2 in low:continue
   yield ''.join(map(str,w))
words=list(domain())
assert len(set(words))==len(words)
jobs=[]
for word in words:
 w=tuple(int(i) for i in word if i<'4')
 a,b=w.count(1),w.count(2)
 if a<=1 and (a==0 or b<=2):
  jobs.append((word,minimum(w,40),4))
 if a==2 or (a==1 and b>=1):
  jobs.append((word,minimum(w,40,True),3))
print('domain',len(words),'jobs',len(jobs),flush=True)

assert len(words)==10 and len(jobs)==len(set(jobs))==12
assert set(words)=={w for w,z,p in jobs}
assert sum(p==4 for w,z,p in jobs)==8
totals=[0,0,0]
for w,z,p in jobs:
 row=subprocess.check_output(['./columns',w,str(z),str(p)],text=True).split()
 assert len(row)==4 and row[0]==w
 raw,pairs,survivors=map(int,row[1:])
 assert raw>=pairs>=survivors==0
 print(w,z,p,raw,pairs,survivors,flush=True)
 totals=[x+int(y) for x,y in zip(totals,row[1:])]
print('total',*totals)
assert totals==[92218501, 48866437, 0]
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
