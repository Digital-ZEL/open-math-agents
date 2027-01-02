# Deficit between nine and eleven at 115 edges

Suppose a maximal triangle-free graph on 28 vertices has maximum degree nine, 115 edges and at least sixteen edges on every fourteen vertices. Fix a degree-nine vertex x such that the eighteen rows T outside its closed neighborhood span 40 edges. The nine neighbors of x are the owners. The support of a row is the set of its adjacent owners, and w is its support size.

**The total deficit D = Σ max(4−w,0) lies between nine and eleven.** In particular the excess above four is at least three. This computer-assisted reduction leaves the 115-edge case open.

## Costs and the equality case

The weight sum is 115 − 9 − 40 = 66. Every weight is positive by maximality. Thus the excess above four is D − 6. For rows S put f(S) = w(S) + e(S), where w is summed and e counts internal edges. Write d(S) for the sum of degrees in T. The [deletion floors](README.md) on thirteen through sixteen rows give bounds 12, 18, 21 on d(S) − e(S) at sizes two, three and four respectively.

Every five rows have f ≥ 16 by adjoining all owners. Sum over extensions of a four-set S by a row. This gives 224 ≤ 13f(S) + 66 + 21, so f ≥ 11. Extending triples gives 165 ≤ 14f + 66 + 18, so f ≥ 6.

Consider a pair P of cost p ≤ 3. Each of the sixteen outside costs c(i) = w(i) + deg_P(i) is at least 6 − p. Their sum is at most 78 − p by the pair deletion bound. At most five costs are at most four, since any six such rows contain an independent triple by R(3,3) = 6, violating the five-row bound with P.

* If p = 2, at least four costs equal four since the total is at most 76. Those rows form a clique by the four-row bound, impossible. Thus p ≥ 3 and two ones must be adjacent. There cannot be three ones.
* If p = 3, at most one cost is three by the four-row bound. If one is three, at least three others equal four since the total is at most 75. All these fours must see the three and so are independent, again impossible.
* Hence at p = 3 there are exactly five fours and eleven fives. The five fours induce a five-cycle. They have no independent triple and no triangle, so every degree there is exactly two. In particular every weight is at most five.

If the pair consists of two ones, its endpoints are adjacent and every outside row sees at most one endpoint. Thus every other weight is at least three. The cost sum is 75, so 75 − (66 − 2) = 11 edges leave the pair. At most four go to the five-cycle, since each endpoint has independent neighbors. Every weight-five row lies among the eleven outside costs of five and misses both endpoints. At least seven of those eleven costs must come from neighbors of the pair, so there are at most four weight-five rows.

## Excluding deficits six through eight

Enumerate sorted positive weight lists of length eighteen and sum 66. Require D in {6,7,8}, at most two ones and the first five weights summing to at least ten (five triangle-free vertices span at most six edges). This gives 35 lists. We deliberately retain some cases already excluded by the equality argument.

Use L for the k rows below four and U for the rest. Let p, e and h now count edges inside L, inside U and between them, summing to 40. For k from two through eight the respective lower bounds on e used here are

    25, 22, 19, 16, 12, 8, 2.

For k ≤ 5 average the sixteen-edge bound over thirteen-element subsets of U, adjoining x. This gives 78e ≥ 16 times the number of pairs in U. For six through eight use the [same subset counts](exclude114.md). For six, 6e + h ≥ 96. For seven, 21e + 6h + p ≥ 336 and 315 + 10p ≥ 336 from the five-row costs in L. For eight, 56e + 21h + 6p ≥ 896.

Run the [column search](nine114.md) with total incidence 66. An owner column is independent. Two ones cannot share a column. A one and a two **are allowed** to share one in this search. The independent four-, five- and six-row thresholds are still 11, 16 and 22. The seven-entry adjusted test and the two largest intersections for an eight-column depend only on the fourteen-vertex bound and remain unchanged. As in [the previous exclusion](exclude114.md), enforce the floor on disjoint pairs in U throughout. The final tests use the graph of all disjoint pairs to bound the available degree sum, coverage, forced incidences, five-row costs and, for k ≥ 5, edges on thirteen rows containing U.

Compile the C++ block as `g++ -O3 -std=c++17 -march=native -fopenmp check.cpp -o check`. Run `./check 11 0` and repeat with the first two fields of every line. The first string gives light weights, the second weights above four (0 means none), with all other weights four. Counts are column multisets before and after the forced-overlap screen and those admitting a surviving assignment. The optional block range is half-open. Each block covers up to 512 multisets.

```text
11 0 1 1 0
112 55 4348 4348 0
112 6 77 77 0
113 5 127 127 0
122 5 870 870 0
123 0 84 84 0
222 0 78 78 0
1133 55 63531 63531 0
1133 6 1450 1450 0
1223 55 158112 158112 0
1223 6 5132 5132 0
1233 5 26581 26581 0
1333 0 271 271 0
2222 55 8696 8696 0
2222 6 707 707 0
2223 5 4112 4112 0
2233 0 1047 1047 0
12333 55 943783 848093 0
12333 6 25223 25223 0
13333 5 6788 6788 0
22233 55 292919 271084 0
22233 6 12440 12440 0
22333 5 25883 25883 0
23333 0 679 679 0
133333 55 59408 52171 0
133333 6 2420 2420 0
223333 55 173477 121131 0
223333 6 6954 6635 0
233333 5 3115 2829 0
333333 0 56 56 0
2333333 55 4640 2800 0
2333333 6 244 187 0
3333333 5 16 16 0
33333333 55 6 0 0
33333333 6 1 1 0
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
vector<int> canon[60][32768];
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
 if(!set<string>{"11-0","123-0","1333-0","222-0","2233-0","23333-0","333333-0","113-5","122-5","1233-5","13333-5","2223-5","22333-5","233333-5","3333333-5","112-55","112-6","1133-55","1133-6","1223-55","1223-6","12333-55","12333-6","133333-55","133333-6","2222-55","2222-6","22233-55","22233-6","223333-55","223333-6","2333333-55","2333333-6","33333333-55","33333333-6"}.count(lo+"-"+hi))return 2;
 if(hi=="0")hi="";
 minU=K==8?2:K==7?8:K==6?12:K==5?16:K==4?19:K==3?22:25;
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
  if(c.count[1]>1)continue;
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
 pick(0,0,need,66,true);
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

## Further necessary conditions

The [earlier deficit bound](https://github.com/Digital-ZEL/open-math-agents/pull/105) gives D ≤ 12. Enumerate sorted lists of eighteen positive weights at most nine with sum 66, cheapest five summing to at least ten, D from nine through twelve and at most two ones. With two ones apply the restrictions above (no two, no weight above five, at most four fives). With a one and at least three twos forbid any weight above five. Indeed in the presence of such a weight, the cost-three case is impossible, forcing the one to see all three twos. They form a star of four-row cost ten.

These filters leave 238 lists. The following 53 integer inequalities reduce that to **185 candidate lists**. For a fixed weight list let a column type be any submultiset of size at most eight. When present the cheapest two, three, four, five and six entries must sum to at least 3, 6, 11, 16 and 22 respectively. For seven and eight entries the total must reach 26 and 30 respectively by the [intersection sums](nine114.md). For a score vector indexed by the distinct weights in ascending order, the sum of scores in a column is at most the maximum over these types. Across all columns each row appears exactly as many times as its weight. A score total exceeding nine times the maximum is therefore impossible.

Each line below gives a weight list followed by the score vector. This Python check verifies every strict inequality by enumerating the column types. Save the lines as `scores.txt`.

```python
from itertools import combinations_with_replacement as multisets
seen = set()
for line in open("scores.txt"):
    word, *scores = line.split()
    w = list(map(int, word))
    assert len(w) == 18 and sum(w) == 66 and w == sorted(w)
    assert word not in seen
    seen.add(word)
    score = dict(zip(sorted(set(w)), map(int, scores), strict=True))
    demand = sum(v * score[v] for v in w)
    for size in range(9):
        for a in multisets(score, size):
            if any(a.count(v) > w.count(v) for v in set(a)):
                continue
            if any(sum(a[:k]) < b for k,b in [(2,3),(3,6),(4,11),(5,16),(6,22)] if size >= k):
                continue
            if size == 7 and sum(a) < 26 or size == 8 and sum(a) < 30:
                continue
            assert demand > 9 * sum(score[v] for v in a)
assert len(seen) == 53
```


```text
123333333444444459 243 153 162 81 72 108
133333333344444459 29 99 48 37 45
133333333344444558 173 117 58 29 25
133333333444444449 93 135 69 99
133333333444444458 219 171 84 78 96
222233334444444459 195 135 78 60 81
222233344444444449 108 72 36 54
222333333444444459 102 81 44 31 45
222333334444444449 99 72 36 63
223333333344444459 67 87 42 32 36
223333333344444468 126 90 54 45 45
223333333344444477 140 102 66 58
223333333344444558 121 87 47 28 26
223333333344445557 189 135 81 27 27
223333333444444449 128 114 61 81
223333333444444458 188 186 92 82 106
223333334444444448 141 99 54 75
233333333334444459 12 45 21 21 27
233333333334444468 54 81 45 18 27
233333333334444477 47 84 47 23
233333333334444558 11 57 34 10 8
233333333334444567 40 69 41 19 12 5
233333333334444666 75 72 42 0
233333333334445557 90 72 54 9 18
233333333334445566 154 123 69 32 15
233333333344444449 12 63 33 36
233333333344444458 49 99 48 37 34
233333333344444467 292 207 111 75 77
233333333344444557 102 99 48 24 15
233333333344445556 315 243 144 45 36
233333333444444448 76 129 64 70
233333333444444457 141 153 75 78 57
333333333333444459 36 16 5 9
333333333333444468 36 16 6 8
333333333333444477 36 16 14
333333333333444558 36 12 10 8
333333333333444567 36 12 5 6 7
333333333333444666 36 27 0
333333333333445557 36 16 3 14
333333333333445566 36 15 12 0
333333333333455556 54 29 10 12
333333333334444449 57 21 27
333333333334444458 33 20 5 8
333333333334444467 33 20 6 7
333333333334444557 33 16 10 7
333333333334444566 39 26 16 6
333333333334445556 57 33 12 12
333333333344444448 63 21 15
333333333344444457 96 39 37 14
333333333344444556 81 39 24 18
333333333344445555 81 48 15
333333333444444447 54 24 12
333333333444444456 144 63 63 54
```

## Excluding deficit twelve

Of the 185 lists, 74 have D = 12. Group them by the string of weights below four. Here is a reproducible way to count the lists after the score tests. Use the same scores file as above.

```python
from itertools import combinations_with_replacement
from collections import Counter
excluded = {line.split()[0] for line in open("scores.txt")}
before = set()
remain = Counter()
lights = Counter()
for w in combinations_with_replacement(range(1,10),18):
    if sum(w)!=66 or sum(w[:5])<10 or w.count(1)>2:
        continue
    d=sum(max(0,4-i) for i in w)
    if not 9<=d<=12:
        continue
    if w.count(1)==2 and (2 in w or max(w)>5 or w.count(5)>4):
        continue
    if 1 in w and w.count(2)>=3 and max(w)>5:
        continue
    word=''.join(map(str,w))
    before.add(word)
    if word in excluded:
        continue
    remain[d]+=1
    if d==12:
        lights[''.join(str(i) for i in w if i<4)]+=1
        if word.startswith("3"*12):assert word=="3"*12+"5"*6
assert excluded<=before and len(before)==238
assert remain=={9:24,10:40,11:47,12:74}
print(lights)
```

**Six twos.** Each five of them must span six edges. Summing gives at least nine edges on the six rows. Equality in Mantel forces a complete bipartite graph with parts of size three. There is at least one row of weight four since the excess is six and twelve rows are outside the six twos. It must meet both parts by the four-row cost bound on that row with either part. This creates a triangle.

**Other light strings.** No five light rows can be independent. Thus the light graph has maximum degree at most four. On n light rows its minimum degree is at least n − 9, since nine nonneighbors would contain an independent four by R(3,4) = 9. Generate all triangle-free graphs with these degree bounds. Try all placements of the ones and twos and test costs on subsets of sizes two through five. Of the ten remaining strings only twelve threes admit any graph. There are twelve such graphs up to isomorphism.

**Twelve threes.** The score check above leaves only six fives as the remaining weights for this light string. They are independent since any two supports of size five intersect. If the light graph has p edges, the sum of the degrees in T of its twelve vertices is 40 + p. Enumerate these degrees between the light degrees and six. For subsets of sizes one through five impose the [deletion bounds](endpoint40.md) on degree sum less internal edges. The only surviving result has p = 20 and all twelve degrees equal to five.

There are therefore twenty edges from the six heavier rows to the light rows. Each heavier row has degree in T at most four, so at least two have degree four. Choose a shared owner of these two. Every owner has exactly four light neighbors, since there are 36 light incidences and each column contains at most four light rows. Delete those four light neighbors and the two chosen heavier rows from T. These six are independent and remove 4 · 5 + 2 · 4 = 28 edges. The remaining twelve rows span twelve edges. Adjoin x and the shared owner. This adds at most three edges, one from x and at most two to the remaining rows, contradicting the required sixteen.

Thus **9 ≤ D ≤ 11** with 24, 40 and 47 candidate weight lists respectively. None of these counts asserts existence. To reproduce the light graph and degree checks, run the following Python 3 code with nauty's `nauty-geng` on PATH (graph6 output).

```python
from itertools import combinations
from subprocess import check_output
def graphs(n):
    raw=check_output(['nauty-geng','-q','-t','-D4','-d'+str(max(0,n-9)),str(n)])
    for row in raw.splitlines():
        assert row[0]==63+n
        a=[set() for _ in range(n)]
        for j in range(n):
            for i in range(j):
                r=j*(j-1)//2+i
                if (row[1+r//6]-63)>>(5-r%6)&1:
                    a[i].add(j)
                    a[j].add(i)
        yield a

def costs(a,s):
    n=len(a)
    tests=[]
    for k,r in [(5,16),(4,11),(3,6),(2,3)]:
        for b in combinations(range(n),k):
            B=set(b)
            lim=3*k+sum(len(a[i]&B) for i in b)//2-r
            if lim<0:return False
            if lim<sum(3-int(v) for v in s[:k]):tests.append((B,lim))
    for ones in combinations(range(n),s.count('1')):
        x=set(ones)
        for twos in combinations(set(range(n))-x,s.count('2')):
            y=set(twos)
            if all(2*len(B&x)+len(B&y)<=lim for B,lim in tests):return True
    return False

def degrees(a):
    n=len(a)
    p=sum(map(len,a))//2
    bounds=[[] for _ in a]
    for k,r in enumerate([8,12,18,21,24],1):
        for b in combinations(range(n),k):
            e=sum(j in a[i] for i,j in combinations(b,2))
            bounds[b[-1]].append((b,r+e))
    def extend(t,left):
        i=len(t)
        if i==n:
            if left==0:yield (p,t)
            return
        for d in range(max(len(a[i]),left-6*(n-i-1)),min(6,left)+1):
            v=t+[d]
            if all(sum(v[j] for j in b)<=r for b,r in bounds[i]):
                yield from extend(v,left-d)
    yield from extend([],40+p)

strings='1222333 12233333 123333333 1333333333 2222233 22223333 222333333 2233333333 23333333333 333333333333'.split()
for s in strings:
    good=[a for a in graphs(len(s)) if costs(a,s)]
    print(s,len(good))
    if len(s)<12:assert not good
    else:
        assert len(good)==12
        assert [t for a in good for t in degrees(a)]==[(20,[5]*12)]
```
