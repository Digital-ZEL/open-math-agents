// Exact cover on triples of large numbers. The two prescribed offsets
// are the already assigned small neighbors of a large cell.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <set>
using namespace std;
mt19937 gen(44047);
int priority;
struct Cover {
 struct Entry {int u,d,l,r,c,row;};
 vector<Entry> t;
 vector<int> count;
 vector<int> picks;
 int maxCalls;
 Cover(int size, int budget):t(size+1),count(size+1),maxCalls(budget){
  t.reserve(300000);
  for(int j=0;j<=size;j++)t[j]={j,j,j?j-1:size,j<size?j+1:0,j,-1};
 }
 void insert(int serial,array<int,4> cols){
  int off=t.size();
  for(int k=0;k<4;k++){
   int col=cols[k]+1, last=t[col].u, ptr=t.size();
   t.push_back({last,col,off+(k+3)%4,off+(k+1)%4,col,serial});
   t[last].d=t[col].u=ptr;count[col]++;
  }
 }
 void erase(int c){
  t[t[c].l].r=t[c].r;t[t[c].r].l=t[c].l;
  for(int u=t[c].d;u!=c;u=t[u].d)
   for(int p=t[u].r;p!=u;p=t[p].r){
    t[t[p].u].d=t[p].d;t[t[p].d].u=t[p].u;count[t[p].c]--;
   }
 }
 void restore(int c){
  for(int u=t[c].u;u!=c;u=t[u].u)
   for(int p=t[u].l;p!=u;p=t[p].l){
    t[t[p].u].d=p;t[t[p].d].u=p;count[t[p].c]++;
   }
  t[t[c].l].r=t[t[c].r].l=c;
 }
 bool find(){
  if(!t[0].r)return true;
  if(--maxCalls<=0)return false;
  int c=t[0].r;
  for(int k=t[c].r;k!=0;k=t[k].r)if(count[k]<count[c])c=k;
  if(!count[c])return false;
  vector<pair<long long,int>> opt;
  for(int i=t[c].d;i!=c;i=t[i].d){
    long long score=1;
    for(int p=t[i].r;p!=i;p=t[p].r)score*=count[t[p].c];
    // Keep other scarce choices available. Prefer to spend abundant columns.
    score = -(score * 1000 / (100+(gen()%priority)));
    opt.emplace_back(score,i);
  }
  sort(opt.begin(),opt.end());
  erase(c);
  for(auto [score,i]:opt){ if(maxCalls<=0)break;
   for(int p=t[i].r;p!=i;p=t[p].r)erase(t[p].c);
   if(find()){picks.push_back(t[i].row);return true;}
   for(int p=t[i].l;p!=i;p=t[p].l)restore(t[p].c);
  }
  restore(c);return false;
 }
};
int main(int argc,char **argv){
 if(argc>3)gen.seed(atoi(argv[3]));
 int budget=argc>=2?atoi(argv[1]):1500;
 int tries=argc>=3?atoi(argv[2]):18000;
 vector<int> lens;int u,sm=0,lg=0;
 while(cin>>u){lens.push_back(u);sm+=(u+1)/2;lg+=u/2;}
 if (sm<1 || sm>3000 || *min_element(lens.begin(),lens.end())<4) return 2;
 int N=2*(sm+lg);
 for(int run=0;run<tries;run++){
  priority=1+(run%9)*15;
  vector<int> v(sm); iota(v.begin(),v.end(),1);
  // Alternate small vertices with unknowns. Keep most adjacent offsets close.
  // The odd base cycle has one edge with two small endpoints.
  int count=gen()%(sm/7+1);
  while(count--){
   int a=gen()%sm,b=gen()%sm;
   swap(v[a],v[b]);
  }
  vector<pair<int,int>> edges;
  int at=0;
  for(int r:lens){
    if(r%2 && v[at]+v[at+(r-1)/2]<=sm){
      int b=sm-gen()%v[at+(r-1)/2];
      swap(v[at],v[find(v.begin(),v.end(),b)-v.begin()]);
    }
    at+=(r+1)/2;
  }
  bool good=true; at=0;
  vector<int> idx(N+1,-1),high;
  for(int r:lens){
   int k=(r+1)/2;
   if(r%2){
    int x=v[at]+v[at+k-1];
    if(x<=sm||idx[x]!=-1){good=false;break;}idx[x]=-2;
   }
   for(int j=0;j<r/2;j++)edges.emplace_back(v[at+j],v[at+(j+1)%k]);
   at+=k;
  }
  if(!good)continue;
  for(int i=sm+1;i<=N;i++)if(idx[i]==-1){idx[i]=lg+high.size();high.push_back(i);}
  assert((int)high.size()==3*lg);
  vector<array<int,4>> rows;
  for(int i=0;i<lg;i++){
   auto [a,b]=edges[i];
   for(int h:high){
    if(h+max(a,b)>N)break;
    if(idx[h+a]>0&&idx[h+b]>0)rows.push_back({i,idx[h],idx[h+a],idx[h+b]});
   }
  }
  // The priority function randomizes the candidate order.
  Cover dlx(4*lg,budget);dlx.t.reserve(4*lg+1+4*rows.size());
  for(int i=0;i<int(rows.size());i++)dlx.insert(i,rows[i]);
  if(dlx.find()){
   vector<int>w(lg);
   for(int id:dlx.picks)w[rows[id][0]]=high[rows[id][1]-lg];
   int vi=0,wi=0;
   for(int r:lens){for(int j=0;j<r;j++)cout<<(j%2?w[wi++]:v[vi++])<<' ';cout<<'\n';}
   cerr<<"success "<<run<<'\n';return 0;
  }
 }
 return 1;
}
