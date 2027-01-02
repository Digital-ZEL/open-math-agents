# At 116 edges every full vertex has residual at most 42

Let G be maximal triangle-free on 28 vertices, with maximum degree nine, 116 edges and at least sixteen edges in every fourteen vertices. For **every** degree-nine vertex x, the eighteen vertices T outside its closed neighborhood span at most 42 edges. This computer-assisted bound leaves the smaller residuals open.

## Costs

Suppose R = e(T) ≥ 43. The nine neighbors of x are independent and will be called owners. Each row i in T has a nonempty support of adjacent owners by maximality. Its size is w(i). The weight sum W is 107 − R ≤ 64. Write d(S) for the sum of degrees in T over S and f(S) = w(S) + e(S) for cost. Adjoining x shows that thirteen rows span at least sixteen edges. Averaging over single deletions gives floors 19 and 22 for fourteen and fifteen rows.

Sixteen rows span at least 28 edges. Indeed the averaging floor is 26. At 26 the maximum degree is at most four by the fifteen-row floor. At least four vertices have degree four. Deleting two nonadjacent ones contradicts the fourteen-row floor. At 27 the maximum degree is at most five. If it is at most four, at least six vertices have degree four. By R(3,3) = 6 three of them are independent, impossible on deletion. If it is five, deleting a vertex of degree five leaves fifteen vertices with 22 edges and maximum degree at most three. At least fourteen of them have degree three. At least four neighbors of the deleted vertex thus had degree four before deletion. They are independent, giving the same contradiction.

Thus d(S) − e(S) ≤ R − b(s) for s = 1 through 5, with b = (32,28,22,19,16), using degree at most eight for a single row. Adjoining all owners gives f ≥ 16 on five rows. The sum of costs of one-row extensions is (17 − s)f(S) + W + d(S) − e(S). Thus 224 ≤ 13f + 88 for four rows and 165 ≤ 14f + 85 for three, giving floors eleven and six.

For a pair P of cost p the other sixteen rows have outside costs w(i) plus the number of neighbors in P. Their sum is at most 79 − p and each is at least 6 − p. For p ≤ 3 at most five are at most four, since six would contain an independent triple by Ramsey's theorem and violate the five-row bound.

* At p = 2 at least three costs are four. They form a clique by the four-row floor, impossible. Hence the pair floor is three and any two ones are adjacent.
* At p = 3 at most one outside cost is three. If present, every four sees the three by the four-row floor, so these fours are independent and there are at most two. The sum bound now requires exactly two fours and thirteen fives. Otherwise there are four or five fours and the total excess above five is at most one.

## Light rows

Let L consist of the k rows of weight below four, U the rest and D = 4k − w(L). No five light rows are independent, so any row sees at most four of them and each owner contains at most four. Thirteen threes would need 39 owner incidences but only 36 are available.

Nor can twelve light rows include a vertex v of weight at most two. Choose seven nonneighbors of v among the other eleven. An independent triple in these seven together with v costs at most eleven. Each of the other eight light rows must see at least two of these four vertices. The four have at most sixteen edges to the eight, so each of the eight must see exactly two. The graph on the seven therefore has maximum degree at most two, since any three neighbors of one vertex would be an independent triple violating exactness. But there is an independent triple by R(3,3) = 6. Its four other vertices in the seven need eight edges into that triple, exceeding the six available.

Consequently k ≤ 12. If D ≥ 13 the shortest sorted prefix reaching 13 has length five through eleven. There are at most two ones and the cheapest five weights sum to at least ten by Mantel's bound. The driver checks all such prefixes. No triangle-free graph of maximum degree four satisfies the cost floors 3, 6, 11, 16. Among labelings permuting equal weights choose the lexicographically first upper triangle in row order. Consecutive tied rows must have sorted adjacency histories on common earlier rows, since otherwise swapping them improves this labeling.

Since W ≤ 64, we have 8 ≤ D ≤ 12 and total excess above four at most D − 8. This gives 324 sorted lists after the ones and cheapest-five tests. Generate light graphs as above. For k ≤ 9 also apply the pair rules above using exact outside costs on L and just weight lower bounds on U. Only weight-four rows of U can contribute a cost four.

For a light triple J of cost p = 6 or 7 the fifteen outside costs sum to at most 85 − p. At six all are at least five. At seven all are at least four and the fours form a clique by the five-row floor, so at most two occur. Thus the total positive excess above five is at most p − 2. Use the same lower bounds as for pairs.

There are N > 0 weight-four rows. Each has an independent light neighborhood M meeting every light four-set of cost eleven and every triple of cost six. For a cost-seven triple let Z be the other light rows of outside cost four. A miss requires Z contained in M and at most r = 2 − |Z| weight-four rows may miss. For cost six take r = 0. For each light S of size one through five, its edges to weight-four rows number at most

    min(R − b(s) + e(S), sum over S of (9 − w(i))) − sum over S of light degrees.

This must cover N times the minimum of |M ∩ S| over allowed neighborhoods, and at least N − r whenever every allowed neighborhood hitting J hits S.

## Support enumeration

109 lists remain. For k = 3,4,5 take 22,19,16 respectively as lower bounds on z = e(U). Otherwise put n = k − 5 and p = e(L). Summing the five-row costs in L gives

    C(k−2,3)p ≥ 16 C(k,5) − w(L) C(k−1,4).

Sum the thirteen-row bound on U together with each n-subset of L to obtain

    C(k,n)z + C(k−1,n−1)(R−z−p) + C(k−2,n−2)p ≥ 16 C(k,n).

Take a negative lower binomial index to give zero. The left side decreases with p, so substitute its nonnegative integer lower bound and take the least feasible z.

For any owner column, the two through five cheapest entries, when present, meet the cost floors above by independence. Six entries sum to at least 22 by adjoining the other eight owners. For seven entries in column A, subtract one for every entry also in any fixed other column B. Their adjusted sum must be at least 23 by adjoining the seven owners outside A and B. For eight entries the analogous bound after two other columns are discounted is 24.

If a whole column has size m and weight sum t, its intersections with the eight other columns sum to t − m. For m = 7 each intersection is at most t − 23, giving t ≥ 26. For m = 8 every two intersections sum to at most t − 24, giving t ≥ 30.

Indeed a column is independent and contains at most eight rows by the degree cap. For size eight an intersection a also satisfies 7a + (t − 8 − a) ≤ 7(t − 24) by summing the two-discount tests, hence a ≤ t − 27. To test a proposed intersection of size a, the largest adjusted entry is at least the maximum of the heaviest weight minus one and the (a+1)st heaviest weight when present. Dropping that entry must leave at least 23. This yields a cap even before assigning specific rows.

Enumerate unordered multisets of nine columns with each weight class used exactly its population times its weight. For every pair, the minimum overlap summed over classes by pigeonhole must fit both caps. The two identical counters in the output count this same stage. For subsets of large columns the sum of overlaps is bounded below by distributing each class's incidences as evenly as possible over its rows, by convexity of the binomial coefficient of order two. Check this against the sum of caps.

Assign actual rows in U first and then L. Within each class sort tied incidence histories. Require remaining demands to fit, and enforce intersection bounds with exact assigned overlaps plus unavoidable unassigned overlaps. A known unshared weight can be dropped in the seven-entry test. Each column's light overlaps must eventually sum to its number of twos plus twice its number of threes. A pair in U can contribute to z only if supports are still disjoint and their remaining demands fit in distinct future columns. A failed search looking only at a prefix of column types also excludes the same prefix elsewhere.

At completion take the graph of disjoint supports, which contains every possible T edge. Its degrees capped at 9 − w must sum to at least 2R. Each missing owner must occur on a possible neighbor by maximality. A disjoint pair without a common possible row neighbor is forced adjacent, also by maximality. Check forced degrees, the small-set cost floors and the thirteen-row edge bound after removing five light rows, always allowing all possible edges for lower bounds.

**Across 109 lists, 3,772,112 column multisets pass the pair screen and zero admit an assignment passing these necessary tests.** This contradicts R ≥ 43.

## Reproduction

Save the Python block as driver and the C++ block as search.cpp. Run with assertions enabled. The Python output gives the list, lower bound on z, pair floor, pair-screen count and survivor count. Allow several minutes or longer for large cases.

    g++ -std=c++17 -O3 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp search.cpp -o search
    OMP_NUM_THREADS=3 python3 driver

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

def checks(w,g,word):
 n=len(w);N=word.count('4');V=frozenset(range(n));R=107-sum(map(int,word))
 def e(a):return sum(len(g[j]&a) for j in a)//2
 def f(a):return sum(w[j] for j in a)+e(a)
 q=[]
 for a in subsets(V,3):
  p=f(a)
  if p>7:continue
  costs={j:w[j]+len(g[j]&a) for j in V-a}
  z={j for j in costs if costs[j]==4}
  if sum(max(0,i-5) for i in list(costs.values())+list(map(int,word[n:])))>p-2:return False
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

def possible(w,g,s):
 V=set(range(len(w)))
 for i,j in combinations(V,2):
  if w[i]+w[j]+int(j in g[i])!=3:continue
  c=[w[k]+len(g[k]&{i,j}) for k in V-{i,j}]
  # Either a three, two fours and thirteen fives, or four/five fours and rest >= five
  hi=list(map(int,s[len(w):]))
  if 3 in c:
   if c.count(3)>1 or c.count(4)>2 or max(c+hi)>5:return False
   if c.count(4)+hi.count(4)<2:return False
  else:
   if c.count(4)>5 or c.count(4)+hi.count(4)<4:return False
   if sum(max(0,x-5) for x in c+hi)>1:return False
  if min(c+hi)<3:return False
 return checks(w,g,s)

for k in range(5,12):
 for t in cr([1,2,3],k):
  if t.count(1)>2 or sum(t[:5])<10:continue
  if 4*k-sum(t)>=13 and 4*(k-1)-sum(t[:-1])<13:
   assert not graphs(t)
runs=[]
total=0
from itertools import combinations_with_replacement as cr
from math import comb
for k in range(3,13):
 for l in cr([1,2,3],k):
  d=4*k-sum(l)
  if l.count(1)>2 or not 8<=d<=12:continue
  for j in range(d-7):
   for h in cr(range(5,10),j):
    w=l+(4,)*(18-k-j)+h
    if sum(w)>64 or sum(w[:5])<10:continue
    total+=1
    word=''.join(map(str,w))
    if not graphs(l):continue
    if k<=9 and not any(possible(l,g,word) for g in graphs(l)):continue
    r=107-sum(w)
    if k<=5:z=[0,0,0,22,19,16][k]
    else:
     p=max(0,-((comb(k-1,4)*sum(l)-16*comb(k,5))//comb(k-2,3)))
     n=k-5
     z=next(i for i in range(47) if i*comb(k,n)+(r-i-p)*comb(k-1,n-1)+p*(comb(k-2,n-2) if n>=2 else 0)>=16*comb(k,n))
    runs.append((word,z,3))

assert total==324 and len(runs)==109
count=0
for word,z,pair in runs:
 a,b,c,d=subprocess.check_output(['./search',word,str(z),str(pair)],text=True).split()
 assert a==word and b==c and int(d)==0
 count+=int(b)
 print(word,z,pair,b,d,flush=True)
assert count==3772112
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
