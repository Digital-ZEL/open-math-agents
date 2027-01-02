// Compare the original, unmodified C++ transition to labeled completions.
#define UNIT
#include "../seven/wide.cpp"
#include <cassert>
#include <numeric>
using namespace std;
using M=unsigned;
int n;
M adj[12],all;
M bit(int i){return 1u<<i;}
int pick(M m){assert(m);return countr_zero(m);}
int count(M m){return popcount(m);}
M boundary(M p){
 M r=0;
 for(M a=p;a;a&=a-1)r|=adj[pick(a)];
 return r&~p;
}
bool close_path(M *a,int start,int u,M seen){
 int len=count(seen);
 if((len==4||len==8)&&(a[u]&bit(start)))return true;
 if(len==8)return false;
 for(M b=a[u]&~seen;b;b&=b-1){
  int v=pick(b);
  if(v>start&&close_path(a,start,v,seen|bit(v)))return true;
 }
 return false;
}
bool bad(M p){
 M a[12];
 for(int i=0;i<n;i++)a[i]=adj[i]&((p&bit(i))?all:p);
 for(int i=0;i<n;i++)if(close_path(a,i,i,bit(i)))return true;
 return false;
}
struct Counts{long long graphs=0,parents=0,pass=0,cycles=0,width=0,skips=0,branch[4]={};} c;
bool same(const State& a,const State& b){
 if(a.n!=b.n||a.front!=b.front)return false;
 for(int u=0;u<a.n;u++)if(a.edge[u]!=b.edge[u]||a.ban[u]!=b.ban[u])return false;
 return true;
}
void test(){
 c.graphs++;
 bool blocked[4096];
 for(M p=0;p<=all;p++)blocked[p]=bad(p);
 for(M p=0;p<all;p++){
  M f=boundary(p);
  if(blocked[p]||count(f)>7)continue;
  M forced=0,linked=0;
  for(M t=f;t;t&=t-1){
   int v=pick(t);
   if(count(adj[v]&p)>=2)forced|=bit(v);
   if(adj[v]&f)linked|=bit(v);
  }
  int pos[12],k=0;
  for(M t=p|f;t;t&=t-1)pos[pick(t)]=k++;
  M vs=forced?bit(pick(forced)):linked?bit(pick(linked)):all&~p;
  for(int mode=0;mode<2;mode++){
   if(mode&&count(f)<2)continue;
   auto reveal=[&](M q,M defer){
    State s;
    M t=boundary(q);
    s.n=count(q|t);
    for(M b=q|t;b;b&=b-1){
     int x=pick(b),i=pos[x];assert(i<s.n);
     if(t&bit(x))s.front|=at(i);
     for(M h=q|t;h;h&=h-1){
      int y=pick(h),j=pos[y];
      if(((bit(x)|bit(y))&q)&&(adj[x]&bit(y)))s.edge[i]|=at(j);
      if(x!=y&&(t&f&bit(x))&&(t&f&bit(y))){
       if((mode&&!(adj[x]&bit(y)))||((bit(x)|bit(y))&defer))s.ban[i]|=at(j);
      }
     }
    }
    return s;
   };
   State old=reveal(p,0);
   c.parents++;
   for(M a=vs;a;a&=a-1){
    int v=pick(a),j=k;
    M q=p|bit(v);
    if(!(f&bit(v)))pos[v]=j++;
    for(M b=adj[v]&~(p|f);b;b&=b-1)pos[pick(b)]=j++;
    M skip=forced?0:linked?(f&(bit(v)-1)):f;
    if(linked&&!forced&&skip)c.skips++;
    State want=reveal(q,skip);
    assert(want.n==j);
    int branch=forced?0:linked?1:(f&bit(v))?2:3;
    c.branch[branch]++;
    for(int w:{7,max(3,count(f))}){
     bool found=false;
     Search(old,w).advance([&](const State& h){if(same(h,want)){found=true;auto key=h.pack();assert(State(key).pack()==key);}});
     bool fits=count(boundary(q))<=w;
     if(found!=(fits&&!blocked[q])){
      cerr<<"disagreement n="<<n<<" graph="<<c.graphs<<" prefix="<<p<<" v="<<v<<" w="<<w<<" mode="<<mode<<endl;
      exit(3);
     }
     if(!fits)c.width++;else if(blocked[q])c.cycles++;else c.pass++;
     if(w==7&&count(f)==7)break;
    }
   }
  }
 }
}
void generate(int i){
 if(i==n){test();return;}
 int need=3-count(adj[i]);
 M avail=all&~(bit(i+1)-1);
 for(M s=avail;;s=(s-1)&avail){
  if(count(s)==need){
   bool ok=true;
   for(M b=s;b;b&=b-1)if(count(adj[pick(b)])>=3)ok=false;
   if(ok){
    adj[i]|=s;
    for(M b=s;b;b&=b-1)adj[pick(b)]|=bit(i);
    generate(i+1);
    for(M b=s;b;b&=b-1)adj[pick(b)]^=bit(i);
    adj[i]^=s;
   }
  }
  if(!s)break;
 }
}
int main(){
 for(n=4;n<=8;n+=2){
  c={};all=bit(n)-1;generate(0);
  cout<<n<<" "<<c.graphs<<" "<<c.parents<<" "<<c.pass<<" "<<c.cycles<<" "<<c.width<<" "<<c.skips;
  for(auto x:c.branch)cout<<" "<<x;
  cout<<endl;
 }
}
