# Excluding 115 edges at maximum degree nine

**There is no maximal triangle-free graph on 28 vertices with maximum degree nine, 115 edges and at least sixteen edges in every fourteen vertices.** This computer-assisted exclusion concerns a single edge total. It does not settle the order-28 problem.

## Reduction to three lists

Suppose G were such a graph. Fix a vertex x of degree nine. Its neighbors are the nine independent owners, and the eighteen vertices outside its closed neighborhood are the rows T. The [residual reduction](profile.md) gives forty edges in T at every such x. The support of a row is the set of adjacent owners. Its weight is the support size. The weight sum is 115 − 9 − 40 = 66.

The [two-sided equality test](paired115.md) leaves the three lists below. Write L for the rows with weight below four and U for the others. For each list use the [degree bound](ten-support115.md) on edges inside U. The last two columns count column multisets passing the pair screen and those admitting a support assignment passing all tests.

| Sorted weights | Edges in U at least | Pair cost floor | After pairs | Surviving |
|---|---:|---:|---:|---:|
| 123333344444445555 | 10 | 3 | 24,647,151 | 0 |
| 133333334444445555 | 7 | 4 | 75,572 | 0 |
| 223333334444445555 | 7 | 4 | 74,762 | 0 |

Here cost means weight sum plus internal edges. Even the cheapest pair in either of the last two lists has weight sum four. The first run allows cost three.

## Seven light rows

Use the optimized support checker at the end of [the preceding note](paired115.md) with the first input. Its eight-entry column sum floor of 31 and intersection cap of five apply equally here, and the special rule for 2222333 is inactive. The pair floor is supplied at runtime. As in the [support enumeration](eleven115.md), relabeling rows of equal weight permits sorting tied support histories. None of the checks requires a particular placement of a one or a two. Save that C++ block as seven.cpp, compile with the flags below and run

    ./seven 123333344444445555 10 3

## Eight light rows

An eight-entry column corresponds to a full neighbor y of x. Its weight sum is eight plus the number of four-cycles through xy. The [equality restriction](paired115.md) gives a lower bound of 24 on the latter number for eight light rows. Its [upper bound](common115.md) is 27. Thus every such column has weight sum between 32 and 35 inclusive. Its intersection with any other column has size at most four, as x is one more common neighbor and y has degree nine.

The following extra pruning rule uses exactly eight light rows. The ten vertices in U together with any three vertices in L induce at least sixteen edges, by adjoining x. Two rows with a shared owner cannot be adjacent. Once the supports in U have been assigned, let D count pairs in U with disjoint supports. During the light assignment let h(i) count rows in U disjoint from the support assigned so far to light row i. This number can only decrease as owners are assigned. For every triple i, j, k of light rows we must have

    D + h(i) + h(j) + h(k) + 2 ≥ 16.

Indeed the triple spans at most two edges by triangle freedom. It suffices to check the three smallest current values of h. At completion the usual disjointness checks still apply. The rule only rejects impossible partial assignments. No disjoint pair is assumed to be an actual edge in a lower bound.

## Reproduction

Use GCC with OpenMP and assertions enabled. The C++ block below is only for the last two inputs. For each program the output is the input word followed by two copies of the count after the pair screen, then the survivor count. Branches failing the pair screen are discarded before either counter is incremented. Progress on standard error is not a completion certificate.

    g++ -O3 -std=c++17 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp seven.cpp -o seven
    g++ -O3 -std=c++17 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp eight.cpp -o eight
    export OMP_NUM_THREADS=4
    ./seven 123333344444445555 10 3
    ./eight 133333334444445555 7 4
    ./eight 223333334444445555 7 4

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

int available[512],activeEdges;
#pragma omp threadprivate(available,activeEdges)
bool crossing(Arr a){
 activeEdges=0;
 for(int i=K;i<18;i++)for(int j=K;j<i;j++)activeEdges+=!(a[i]&a[j]);
 for(int m=1;m<512;m++)if(bits(m)<=3){
   int covered=0;
   for(int i=m;i;i&=i-1)covered|=U[__builtin_ctz(i)];
   available[m]=18-K-bits(covered);
 }
 available[0]=18-K;
 return true;
}
bool feasible(Arr a){
 int low[3]={20,20,20};
 for(int i=0;i<K;i++){
   int y=available[a[i]];
   if(y<low[2]){low[2]=y;if(low[2]<low[1])swap(low[2],low[1]);if(low[1]<low[0])swap(low[0],low[1]);}
 }
 if(low[0]+low[1]+low[2]+activeEdges<14)return false;
 return true;
}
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
   if(ok&&feasible(next)&&light(step+1,next))return true;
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
   return crossing(a)&&light(0,a);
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
  if(c.n==8&&(c.sum<32||c.sum>35))continue;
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
  if(c.n==8)c.cap=min(c.cap,4);c.small=l.second;c.big=h.second;types.push_back(c);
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
 if(true)cerr<<chunk<<"/"<<chunks<<endl; int nsol=0;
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
