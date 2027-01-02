# Excluding residual 42 at 116 edges

Let G be maximal triangle-free on 28 vertices, with maximum degree nine and 116 edges. Assume every fourteen vertices span at least sixteen edges. **For every degree-nine vertex x, at most 41 edges lie outside its closed neighborhood.** This is a computer-assisted necessary condition. The edge total 116 remains open.

## Proof

By the [upper bound](residual116.md) it suffices to rule out exactly 42 edges among the eighteen vertices T outside the closed neighborhood of x. Call the nine neighbors of x owners. The weight of a row in T counts its adjacent owners. The [common-neighbor reduction](common116.md) leaves the eight sorted lists below, totaling 65 incidences each. We apply the same support test to these previously skipped inputs. All use pair cost floor three.

Write L for the k rows of weight below four, U for the rest, p for the number of edges in L and z for the number in U.

* At k = 5, adjoining x to U gives fourteen vertices, so z ≥ 16.
* At k = 6, sum the cost floor sixteen over the six five-subsets of L. Each weight occurs five times and each edge four times, so 5w(L) + 4p ≥ 96. For each light row v the thirteen vertices U together with v span at least sixteen edges. Summing gives 6z + (42 − z − p) ≥ 96. Thus z ≥ 13 for weights 113333 and 122333 and z ≥ 12 for 123333.
* For 2222333 and 133333333 use z ≥ 10 and z ≥ 6 respectively from the degree calculation in [the preceding note](common116.md). Its driver checks these bounds even though it skips these two support runs. The code below repeats both degree checks. There are respectively 28 and 3 light graphs under the sorted-history convention. If z were below the bound b, the sum of light degrees in T would be at least 43 + p − b. Lowering degrees to exactly that target preserves each subset upper bound and is possible because the sum of light graph degrees is only 2p. No such degree vector exists.

For clarity the support test counts multisets of nine column types after the pair screen. Each column is an independent set of at most eight rows. Each row of weight w must occur in exactly w columns. The intersection tests follow by discounting other owners as in the [original support enumeration](residual116.md). Two rows with a common owner cannot be adjacent. Consequently at least z pairs inside U must be allowed disjoint supports. At completion all possible edges together still have to meet the deletion, degree and cost tests of that enumeration. Every actual graph would survive. The special two-ones-and-six test in the previous note is unnecessary here.

| Sorted weights | Lower bound on z | After pairs | Surviving |
|---|---:|---:|---:|
| 113334444444444455 | 16 | 265,155 | 0 |
| 122234444444444555 | 16 | 3,527,595 | 0 |
| 122334444444444455 | 16 | 1,637,623 | 0 |
| 113333444444444555 | 13 | 4,802,365 | 0 |
| 122333444444444555 | 13 | 23,419,626 | 0 |
| 123333444444444455 | 12 | 694,107 | 0 |
| 222233344444445555 | 10 | 8,625,800 | 0 |
| 133333333444445555 | 6 | 20,765 | 0 |
| Total | | 42,993,036 | 0 |

All eight counts of surviving multisets are zero. This rules out residual 42 for the arbitrary x.

## Reproduction

Save the Python block as driver and the C++ block as search.cpp. Use assertions and Python 3 without optimization. Some inputs can take several minutes or longer.

    g++ -O3 -std=c++17 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp search.cpp -o search
    OMP_NUM_THREADS=3 python3 driver

The output gives the list, two copies of the pair-screen count and the survivor count. These counts describe column multisets, not graphs.

```python
from itertools import combinations,combinations_with_replacement as cr
from functools import lru_cache
import subprocess
if not __debug__:raise SystemExit('Use Python without -O')
def subsets(V,k):return list(map(frozenset,combinations(V,k)))
@lru_cache(None)
def graphs(w):
 if not w:return [()]
 n=len(w)-1;out=[]
 for edges in graphs(w[:n]):
  available=[i for i in range(n) if len(edges[i])<4]
  tests=[]
  for j,f in enumerate([3,6,11,16],1):
   for a in subsets(range(n),j):
    deficit=f-w[n]-sum(w[i] for i in a)-sum(len(edges[i]&a) for i in a)//2
    if deficit>0:tests.append((a,deficit))
  for count in range(min(4,len(available))+1):
   for M in subsets(available,count):
    if any(edges[i]&M for i in M):continue
    if n and w[n]==w[n-1] and tuple(i in M for i in range(n-1))<tuple(i in edges[-1] for i in range(n-1)):continue
    if any(len(M&a)<v for a,v in tests):continue
    out.append(tuple(edges[i]|{n} if i in M else edges[i] for i in range(n))+(M,))
 return out

floors={}
for line in ["2222333 28 10","133333333 3 6"]:
 s,num,z=line.split()
 if len(s)<7:continue
 w=tuple(map(int,s)); n=len(w); total=0
 for g in graphs(w):
  total+=1
  p=sum(map(len,g))//2
  bounds=[]
  for i in range(n):
   tests=[]
   for m,b in enumerate([8,14,20,23,26],1):
    for a in subsets(range(i),m-1):
     tests.append((a,b+len(g[i]&a)+sum(len(g[j]&a) for j in a)//2))
   bounds.append(tests)
  cap=[9-x for x in w]
  def valid(i,v,left):
   if i==n:return left==0
   for d in range(min(cap[i],left),max(len(g[i]),left-sum(cap[i+1:]))-1,-1):
    if all(d+sum(v[j] for j in a)<=b for a,b in bounds[i]) and valid(i+1,v+[d],left-d):return True
   return False
  assert not valid(0,[],43+p-int(z))
 assert total==int(num)
 floors[s]=int(z)
runs="""113334444444444455 16 265155
122234444444444555 16 3527595
122334444444444455 16 1637623
113333444444444555 13 4802365
122333444444444555 13 23419626
123333444444444455 12 694107
222233344444445555 10 8625800
133333333444445555 6 20765"""
for line in runs.splitlines():
 w,z,n=line.split()
 assert len(w)==18 and sum(map(int,w))==65
 s=w.split('4')[0]
 if len(s)==5:b=16
 elif len(s)==6:
  p=(96-5*sum(map(int,s))+3)//4
  b=(54+p+4)//5
 else:b=floors[s]
 assert b==int(z)
 a,c,d,h=subprocess.check_output(['./search',w,z,'3'],text=True).split()
 assert a==w and c==d==n and h=='0'
 print(a,c,d,h,flush=True)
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

int R;
bool light(int step,Arr a){
 if(step==9){
  int adj[18]={},tot=0;
  for(int i=0;i<18;i++){
   for(int j=0;j<18;j++)if(!(a[i]&a[j]))adj[i]|=1<<j;
   tot+=min(bits(adj[i]),9-W[i]);
  }
  if(tot<2*R)return false;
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
  // The total light overlap of this column is fixed.
  int consumed=0;
  for(int j=0;j<step;j++)consumed+=bits(m&L[j]);
  int req=types[order[step]].count[2]+2*types[order[step]].count[3]-consumed;
  for(int j=step+1;j<9;j++)req-=maxShare[j][step];
  if(req>0)continue;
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
 if(z==8){
  static map<array<int,10>,int> lookup;
  if(lookup.empty())for(int i=0;i<types.size();i++)lookup[types[i].count]=i;
  auto it=lookup.find(need);
  if(it==lookup.end()||it->second<first)return;
  int i=it->second;
  for(int j=0;j<8;j++)if(overlap(id[j],i,9)>min(types[id[j]].cap,types[i].cap))return;
  id[8]=i;pick(9,i,{},0,true);return;
 }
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
  if(!p)continue;id[z]=i;pick(z+1,i,r,total-c.n,p);
 }
}
int main(int argc,char**argv){
 if(argc!=4)return 2; floorPair=stoi(argv[3]);assert(floorPair==4||floorPair==3);
 weights=argv[1];assert(weights.size()==18&&is_sorted(weights.begin(),weights.end())&&weights[0]>='1');
 K=count_if(weights.begin(),weights.end(),[](char c){return c<'4';});
 assert(K>=3&&K<=12&&weights.back()<='9');
 minU=stoi(argv[2]);R=107;for(char v:weights)R-=v-48;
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
 if(false)cerr<<chunk<<"/"<<chunks<<endl; int nsol=0;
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
