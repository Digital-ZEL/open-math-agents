# Two-sided equality test for full edges at 115 edges

Suppose G is a maximal triangle-free graph on 28 vertices, with maximum degree nine, 115 edges and at least sixteen edges on every fourteen vertices. Call vertices of degree nine full. At any full x, call its nine neighbors owners and the remaining eighteen vertices rows. A row's weight counts its neighbors among the owners. Use the [residual reduction](profile.md) at every full vertex.

**Only three sorted lists remain after this test.** Moreover, if a full edge lies on exactly 23 four-cycles, both endpoints have the first list below. Thus at either of the other two lists every incident full edge lies on at least 24 four-cycles.

    123333344444445555
    133333334444445555
    223333334444445555

These are computer-assisted necessary conditions. No existence is asserted.

## One support exclusion

The [common-neighbor bound](common115.md) leaves these lists and 222333344444445555. Test the latter with the C++ checker in [the projected support enumeration](eleven115.md), with two additional necessary restrictions. For any eight-entry column B, its owner y is full.

* Its weight sum is at least 31 by the [full-edge bound](full-cycles115.md).
* Its intersection with any other column has size at most four. Indeed y and the other owner have x in common in addition to the intersection. For the reproduction below even the weaker cap of five suffices, by the earlier [weight-six bound](six-bound115.md).

In that C++ block change `if(c.n==8&&c.sum<30)continue;` to `if(c.n==8&&c.sum<31)continue;`. Immediately before `c.small=l.second;` insert `if(c.n==8)c.cap=min(c.cap,5);`. Alternatively use the complete optimized support block at the end of this note. Compile it with `g++ -O3 -std=c++17 -march=native -D_GLIBCXX_ASSERTIONS -fopenmp support.cpp -o columns`. Run

    ./columns 222333344444445555 10 3

The argument ten is the lower bound for edges among rows of weight at least four from the [degree calculation](ten-support115.md) for 2223333. Three is the pair cost floor. After the pair screen there are 8,224,049 column multisets. Zero survive assignment. The raw count before the pair screen is unnecessary. For speed, one can skip a recursive branch immediately when its pair test fails and look up the last column by its required counts, retaining the ordering and pair checks. These changes do not affect the two reported counts.

## Equality through both endpoints

Suppose xy lies on exactly 23 four-cycles with both endpoints full. Put A = N(x) minus y, B = N(y) minus x, and let Z consist of the ten other vertices. By [the equality calculation](full-cycles115.md), Z spans five edges. The sorted weights on B at x and on A at y each belong to

    24444445    33444445    34444444

For z in Z let a(z) and b(z) count neighbors in A and B respectively. These are its weights at x and y. Subtract each feasible column multiset above from each of the three lists. The distinct possible sorted restrictions to Z are the five input strings below. For either weight vector, adjoining all nine owners at its endpoint shows that each five-set of Z has weight sum plus internal edge count at least sixteen. On each edge of Z the two weights sum to at most eight because the endpoints cannot share a neighbor. Finally, at each z,

    a(z) + b(z) + degree in Z ≤ 9.

Label Z so that a is sorted. Enumerate all triangle-free five-edge graphs on those ten labels, all five choices for a, and all distinct permutations for b. The joint check leaves only a and b both of sorted type 1233344555. This can arise only by subtracting 33444445 from the first list. In particular, from either end the eight other owner columns meet the given column in sizes 2, 2, 3, 3, 3, 3, 3, 4, since x contributes the additional common neighbor when computing weights at y.

Exactly six vertices of Z are full. The remaining four have degrees either 5, 7, 7, 7 or 6, 6, 7, 7. These statements follow from subtracting the computed deficiencies from nine.

## Reproduction of the joint check

Compile the following block with GCC using `g++ -O3 -std=c++17 check.cpp -o check`. Run `./check < restricted` with these five lines in restricted.

```text
1233335555
1233344555
1333334555
2233334555
2333333555
```

The first output line gives the counts after testing a alone and after the joint check. Each subsequent line gives sorted a, sorted b, sorted deficiencies in Z and multiplicity. Counts use labels with a fixed in sorted order and need not count distinct graphs up to isomorphism.

```text
2663 63
1233344555 1233344555 0000002224 27
1233344555 1233344555 0000002233 36
```

```cpp
#include <bits/stdc++.h>
using namespace std;
using V=array<int,10>;
vector<V> words;
int G[10],D[10],E[1024];
vector<int> masks[10];
long long single,paired;
map<string,long long> counts;
V a,b;
string key(const V& x){
 V y=x;sort(y.begin(),y.end());string s;
 for(int i:y)s+=char('0'+i);
 return s;
}
bool test(const V& x,int i){
 for(int j=0;j<i;j++)if((G[i]>>j&1)&&x[i]+x[j]>8)return false;
 for(int m:masks[i]){
  int t=x[i]+E[m];
  for(int v=m^(1<<i);v;v&=v-1)t+=x[__builtin_ctz(v)];
  if(t<16)return false;
 }
 return true;
}
void assign(int i,int *left){
 if(i==10){
  ++paired;
  string s=key(a)+" "+key(b)+" ";
  vector<int> d;
  for(int j=0;j<10;j++)d.push_back(9-a[j]-b[j]-D[j]);
  sort(d.begin(),d.end());for(int j:d)s+=char('0'+j);
  counts[s]++;return;
 }
 for(int k=1;k<=min(6,9-D[i]-a[i]);k++)if(left[k]){
  b[i]=k;if(!test(b,i))continue;
  --left[k];assign(i+1,left);++left[k];
 }
}
void visit(int first,int n){
 if(n){
  for(int t=first;t<=45-n;t++){
   int i=1;while(i*(i+1)/2<=t)i++;
   int j=t-i*(i-1)/2;
   if(G[i]&G[j])continue;
   G[i]|=1<<j;G[j]|=1<<i;
   visit(t+1,n-1);
   G[i]^=1<<j;G[j]^=1<<i;
  }
  return;
 }
 for(int i=0;i<10;i++)D[i]=__builtin_popcount(G[i]);
 for(int m=1;m<1024;m++){
  int i=__builtin_ctz(m);
  E[m]=E[m&(m-1)]+__builtin_popcount(G[i]&m);
 }
 for(auto x:words){
  a=x;bool ok=true;
  for(int i=0;i<10;i++)if(!test(a,i)){ok=false;break;}
  if(!ok)continue;
  single++;
  for(auto y:words){
   int left[7]={};for(int z:y)left[z]++;
   assign(0,left);
  }
 }
}
int main(){
 string w;
 while(cin>>w){
  assert(w.size()==10);V v;for(int i=0;i<10;i++)v[i]=w[i]-'0';
  words.push_back(v);
 }
 for(int m=1;m<1024;m++)if(__builtin_popcount(m)==5)masks[31-__builtin_clz(m)].push_back(m);
 visit(0,5);
 cout<<single<<" "<<paired<<endl;
 for(auto [k,v]:counts)cout<<k<<" "<<v<<endl;
}
```

## Optimized support checker

Use only for the stated support input. This version tests the remaining light intersection demand when assigning a column, without revisiting earlier demands. It allows the full remaining pair capacity even if the light multiplicities would give a smaller upper bound. Both relaxations preserve necessary conditions. The first two counters coincide because branches failing the pair test are skipped immediately.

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
  if(c.n==8&&c.sum<31)continue;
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
  if(c.n==8)c.cap=min(c.cap,5);c.small=l.second;c.big=h.second;types.push_back(c);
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
 if(chunk%100==0)cerr<<chunk<<"/"<<chunks<<endl; int nsol=0;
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
