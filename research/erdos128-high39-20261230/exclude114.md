# Excluding 114 edges with a 40-edge residual

**There is no maximal triangle-free graph on 28 vertices of maximum degree nine and 114 edges in which every fourteen vertices span at least sixteen edges and some degree-nine vertex leaves forty edges outside its closed neighborhood.**

This is a computer-assisted exclusion. Other residual sizes at 114 edges and the general order-28 problem remain open here.

## Weight lists

Suppose such a graph exists. Fix this vertex x, call its nine neighbors owners, and write T for the eighteen other vertices. The support of a row in T consists of its adjacent owners. The weight w of a row is its support size. It is positive by maximality. The owners are independent, so the weight sum is 114 − 9 − 40 = 65.

Let L be the k rows of weight below four, U the remaining rows of T, and D the total shortfall below four on L. The excess above four equals D − 7. By [the previous bound](nine114.md) we need only 7 ≤ D ≤ 9. By [the light-row bound](light114.md), k ≤ 8. By [the cost bounds](deficit114.md) the weight sum plus internal edges on two or four rows is at least 4 or 11 respectively. Thus at most one weight is one. A one forces adjacency to every two. With three twos this gives a star of cost ten, impossible.

Enumerate the nondecreasing strings of at most eight digits from 1,2,3 satisfying these restrictions and summing to 4k − D. The upper string is empty (denoted 0) for D = 7, is 5 for D = 8 and is 6 or 55 for D = 9. Pad with fours to eighteen rows. The table below gives all 29 combinations.

## Edges inside U

Write p, e, h for the numbers of edges inside L, inside U and between them. Their sum is 40. Every thirteen rows span at least sixteen edges, by adjoining x. Every five rows have weight sum plus internal edges at least sixteen, by adjoining the owners.

For k = 3, 4, 5, sum the thirteen-row bound over subsets of U. This gives 78e ≥ 1680, 12e ≥ 224 or e ≥ 16 respectively. The corresponding integer floors are 22, 19 and 16.

For k = 6, 7, 8 take all of U together with k − 5 light rows in turn. Count each edge according to how many choices contain its endpoints.

* For six, 6e + h ≥ 96 gives e ≥ 12.
* For seven, 21e + 6h + p ≥ 336. Summing the five-row cost bound inside L gives 315 + 10p ≥ 336 since the light weights total at most 21. Hence p ≥ 3 and 15e ≥ 96 + 5p gives e ≥ 8.
* For eight, 56e + 21h + 6p ≥ 896 implies 35e ≥ 56 + 15p, so e ≥ 2. At D = 9 the light weights total 23. The five-row bound gives 805 + 20p ≥ 896, hence p ≥ 5 and e ≥ 4.

When D = 9 and k = 6 or 7 use the stronger floors 13 and 10 [proved previously](nine114.md).

## Search and replication

Use the [column enumeration and prefix argument](nine114.md) with these weight lists and floors. Each owner column is independent. For an independent subset of size four, five or six within a column the weights total at least 11, 16 or 22 respectively. For six take the other eight owners. For seven omit the column owner and another owner, so the seven weights less the intersection with the second column must total at least 23. At length eight the whole column has weight sum at least 24 plus its two largest overlaps with distinct other columns. These are necessary conditions even if columns coincide.

For each multiset of nine column types the first screen compares unavoidable overlaps by weight class with the caps from the seven-entry test. Assign U before L. At each prefix count pairs in U still capable of having disjoint supports. An actual edge requires disjointness, so this count must reach the relevant floor for e. Once all rows are assigned, use the graph of disjoint pairs as an upper bound on available edges as in the preceding search. For k ≥ 5 test each thirteen-row set containing all of U in that graph. For k < 5 only the averaged thirteen-row test is needed for this part of the search. Additional tests in the code are the degree sum, owner coverage, forced incident edges and five-row costs described in the preceding proof.

Compile with GCC using `g++ -std=c++17 -O3 -march=native -fopenmp check.cpp -o check`. Run `./check 122 0` and likewise for every pair of strings in the first two columns. The last three columns count type multisets before the overlap screen, after it, and with a surviving assignment. The optional start and stop block arguments select a half-open interval of 512-multiset blocks. Each block starts independently. A case with no multisets has zero blocks.

```text
122 0 42 42 0
1233 0 842 842 0
2223 0 272 272 0
13333 0 459 459 0
22333 0 1206 1206 0
233333 0 272 272 0
3333333 0 6 6 0
1223 5 8707 8707 0
2222 5 1138 1138 0
12333 5 52246 52246 0
22233 5 24273 24273 0
133333 5 4387 4387 0
223333 5 11589 11045 0
2333333 5 247 214 0
33333333 5 0 0 0
12233 55 1386815 1271879 0
12233 6 43200 43200 0
22223 55 46452 41984 0
22223 6 1633 1633 0
123333 55 792301 558653 0
123333 6 23377 20614 0
222333 55 273868 169387 0
222333 6 8714 8320 0
1333333 55 15811 11125 0
1333333 6 699 648 0
2233333 55 22187 10908 0
2233333 6 1036 750 0
23333333 55 50 3 0
23333333 6 3 2 0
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
int K,minU;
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
 for(int i=0;i<(1<<K);i++)if(bits(i)==K-5){
  int t=(((1<<(18-K))-1)<<K)|i,z=0;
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
vector<int> canon[60][16384];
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
  if(n>=minU&&heavy(step+1,next))return true;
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
 bool d9=(hi=="6"||hi=="55");
 if(d9){
  if(!set<string>{"12233","22223","123333","222333","1333333","2233333","23333333"}.count(lo))return 2;
 }else{
 if(hi=="0")hi="";
 if(hi.empty()){
  if(!set<string>{"122","1233","2223","13333","22333","233333","3333333"}.count(lo))return 2;
 }else if(hi!="5"||!set<string>{"1223","2222","12333","22233","133333","223333","2333333","33333333"}.count(lo))return 2;
 }
 minU=d9?(K==8?4:K==7?10:K==6?13:16):(K==8?2:K==7?8:K==6?12:K==5?16:K==4?19:22);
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
 if(start<0||(start>=stop&&(argc==5||chunks!=0))||stop>chunks)return 2;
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
 cout<<lo<<" "<<argv[2]<<" "<<raw<<" "<<passed<<" "<<sol<<endl;
}
```
