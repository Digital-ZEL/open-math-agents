# Common neighbors at residual 42 and 116 edges

Let G be maximal triangle-free on 28 vertices with maximum degree nine and 116 edges. Suppose every fourteen vertices span at least sixteen edges. Let x have degree nine and suppose the eighteen vertices T outside its closed neighborhood span exactly 42 edges.

**Each vertex in T shares at most five neighbors with x. Between two and four vertices in T share exactly five with x.** The number sharing at most three lies between five and nine inclusive. This is a local statement about such an x. In particular, if the minimum residual at degree-nine vertices is 42, the [upper bound](residual116.md) makes this applicable at every degree-nine vertex.

## Reduction

Use the notation, cost floors, light graph tests and support enumeration of [the preceding proof](residual116.md). The sum of weights is now 116 − 9 − 42 = 65. The small-set bounds there still hold because W + R remains 107 and R ≥ 40 suffices for the singleton deletion bound. In particular the same forbidden-prefix check gives D ≤ 12. Now D ≥ 7 and the excess over four is exactly D − 7. The two-ones restriction still gives at least three light rows. Even with twelve light rows there must be at least one weight-four row since the excess is at most five.

There are 230 initial weight lists. Of these 99 pass the light graph screen. We retain the following lists without seeking to certify them as feasible. Each digit is a weight in sorted order.

    113334444444444455
    122234444444444555
    122334444444444455
    113333444444444555
    122333444444444555
    123333444444444455
    222233344444445555
    133333333444445555

## Strengthening the lower bound in U

For five light weight patterns the driver also verifies stronger degree bounds. Let g be a possible induced graph on L, p its edge count and z the number of edges in U. The sum of degrees in T of the light rows is 42 + p − z by counting crossing edges. Each degree lies between the degree in g and nine minus the row weight. For any subset S of one through five light rows the sum of these degrees is at most e(S) plus 8, 14, 20, 23, 26 respectively, by the deletion bounds.

To verify a proposed lower bound b on z, try integer degrees summing to 43 + p − b. A larger sum would allow lowering individual entries to this target while preserving every upper bound, since the lower endpoints sum to 2p and p ≤ 2|L| ≤ 18. No assignment works for any graph in the five checks. The script gives each light pattern, number of graphs in the sorted-history enumeration and lower bound. It uses these bounds only on selected lists, otherwise keeping the original averaging bound.

## The two ones and a six

For 113333444444444456 the two ones are adjacent by the pair floor. The outside costs into that pair sum to at most 76. The six rules out the alternative with a cost three, since that alternative requires all costs to be at most five. Each of the four threes sees at most one of the pair by triangle freedom and must therefore see exactly one. This uses four of the at most five costs of four. At most one weight-four row can miss both ones.

In the C++ checker below this means the two columns containing a one cannot share a three, and can share at most one four. A shared row would be nonadjacent to both ones. These tests are enabled only for this exact list. As in the preceding enumeration the heavy check only reads the current and earlier columns, so the prefix optimization remains valid.

## Reproduction

Use Python 3 and a C++17 compiler with OpenMP. Save the blocks as driver and search.cpp and leave assertions enabled.

    g++ -O3 -std=c++17 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp search.cpp -o search
    OMP_NUM_THREADS=3 python3 driver

The table in the driver gives each tested list, lower bound on z and expected count after pair screening. All runs use pair floor three. The retained lists are explicitly skipped. For the other 91 lists, 14,792,789 column multisets pass the pair screen and zero survive assignment. This does not exclude residual 42.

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
  if l.count(1)>2 or not 7<=d<=12:continue
  for j in range(d-6):
   for h in cr(range(5,10),j):
    w=l+(4,)*(18-k-j)+h
    if sum(w)!=65 or sum(w[:5])<10:continue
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

assert total==230 and len(runs)==99
floormap={}
for line in """133333333 3 6
223333333 20 5
13333333 91 6
1233333 53 10
2222333 28 10""".splitlines():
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
 floormap[s]=int(z)

keep=set("""113334444444444455
122234444444444555
122334444444444455
113333444444444555
122333444444444555
123333444444444455
222233344444445555
133333333444445555""".split())
table="""112444444444444445 22 251
113444444444444444 22 10
122444444444444444 22 65
112344444444444455 19 132385
113344444444444445 19 3260
122244444444444446 19 1820
122244444444444455 19 38318
122344444444444445 19 12089
123344444444444444 19 1028
222244444444444445 19 1138
222344444444444444 19 272
113334444444444446 16 6633
122234444444444456 16 683538
122334444444444446 16 58440
123334444444444445 16 65321
133334444444444444 16 459
222224444444444447 16 248
222224444444444456 16 9241
222224444444444555 16 27587
222234444444444446 16 1633
222234444444444455 16 41984
222334444444444445 16 24273
223334444444444444 16 1206
113333444444444456 13 625180
122333444444444447 13 15483
122333444444444456 13 4557664
123333444444444446 12 25487
133333444444444445 12 4387
222233444444444447 13 1429
222233444444444456 13 213464
222233444444444555 13 934441
222333444444444446 12 8320
222333444444444455 12 169387
223333444444444445 12 11045
233333444444444444 12 272
123333344444444447 8 1632
123333344444444456 8 361029
123333344444444555 10 2512641
133333344444444446 8 648
133333344444444455 8 11125
222233344444444448 9 16
222233344444444457 9 12901
222233344444444466 9 33571
222233344444444556 9 3559648
222333344444444447 8 259
222333344444444456 8 79947
222333344444444555 8 497876
223333344444444446 8 750
223333344444444455 8 10908
233333344444444445 7 214
333333344444444444 7 6
133333334444444447 4 8
133333334444444456 4 677
133333334444444555 6 14640
223333334444444447 4 0
223333334444444456 4 331
223333334444444555 4 6234
233333334444444446 3 2
233333334444444455 3 3
333333334444444445 2 0
133333333444444556 6 1112
223333333444444448 0 0
223333333444444457 0 0
223333333444444466 0 0
223333333444444556 0 156
223333333444445555 5 8696
233333333444444447 0 0
233333333444444456 0 0
233333333444444555 0 1
333333333444444446 0 0
333333333444444455 0 0
233333333344444448 0 0
233333333344444457 0 0
233333333344444466 0 0
233333333344444556 0 0
233333333344445555 0 0
333333333344444447 0 0
333333333344444456 0 0
333333333344444555 0 0
333333333334444448 0 0
333333333334444457 0 0
333333333334444466 0 0
333333333334444556 0 0
333333333334445555 0 0
333333333333444449 0 0
333333333333444458 0 0
333333333333444467 0 0
333333333333444557 0 0
333333333333444566 0 0
333333333333445556 0 0
333333333333455555 0 0""".splitlines()
expected={w:(int(z),int(t)) for w,z,t in map(str.split,table)}
assert len(keep)+len(table)==99 and set(expected)=={w for w,z,p in runs}-keep
total=0
for w,z,p in runs:
 if w in keep:continue
 floor,t=expected[w]
 assert floor==z or floor==floormap[w.split('4')[0]]
 a,b,c,h=subprocess.check_output(['./search',w,str(floor),str(p)],text=True).split()
 assert a==w and int(b)==int(c)==t and int(h)==0
 total+=t
 print(a,b,c,h,flush=True)
assert total==14792789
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
  if(weights=="113333444444444456"&&(m&3))
   for(int h=0;h<step;h++)if((L[h]&3)&&(m&L[h]))ok=false;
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
   if(weights=="113333444444444456"&&c.count[1]&&v.count[1]&&bits(m&U[j]&((1<<16)-1))>1){ok=false;break;}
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
