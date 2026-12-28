// Search only. Every accepted certificate is checked again with exact integers in Python.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
using vi=vector<int>;
using vd=vector<double>;
using Term=pair<string,ll>;
constexpr double eps=1e-8;
int sizeOf(int x){return __builtin_popcount(x);}
struct Search {
  int n,a,m; vi adj,J,deg,freeSet,loss;
  struct Row{string id;vi val;};
  vector<Row> rows;
  void read(string g){
    n=g[0]-63;a=21-n;assert(a==7 || a==8);
    adj.assign(n,0);m=0;
    int p=0;
    for(int y=0;y<n;y++)for(int x=0;x<y;x++,p++)
      if((g[1+p/6]-63)>>(5-p%6)&1)adj[y]|=1<<x,adj[x]|=1<<y,++m;
    for(int e:adj)deg.push_back(sizeOf(e));
    int full=(1<<n)-1;
    loss.resize(full+1);loss[0]=m;
    for(int s=1;s<=full;s++){
      int i=__builtin_ctz(s),t=s&(s-1);
      loss[s]=loss[t]-deg[i]+2*sizeOf(t&adj[i]);
      int cover=s;bool ok=true;
      for(int x=s;x;x&=x-1){
        int r=adj[__builtin_ctz(x)];
        if(r&s){ok=false;break;}
        cover|=r;
      }
      if(ok){
        freeSet.push_back(s);
        if(cover==full && 3<=sizeOf(s) && sizeOf(s)<a)J.push_back(s);
      }
    }
    assert(J.size());
  }
  template<class F> void add(string id,F f){
    vi r;for(int j:J)r.push_back(f(j));
    if(*max_element(r.begin(),r.end())>0)rows.push_back({id,r});
  }
  void cut(int s){
    if(loss[s]<18)add("S"+to_string(s),[&](int j){
      return 18-loss[s]-a*min(sizeOf(j&s),1+sizeOf(j&~s));});
  }
  void limits(){
    for(int i=0;i<n;i++){
      add("U"+to_string(i),[&](int j){return a*((j>>i)&1)+deg[i]-a;});
      add("L"+to_string(i),[&](int j){return 4-deg[i]-a*((j>>i)&1);});
      for(int k=i;k<n;k++)if(i==k || (!(adj[i]>>k&1) && !(adj[i]&adj[k])))
         add("P"+to_string((1<<i)|(1<<k)),[&](int j){return 1-a*(j>>i&j>>k&1);});
    }
  }
  vector<Term> solve(){
    // Maximize the common lower bound t, with nonnegative multipliers summing to <=1.
    // Start with slack variables basic. Last row holds negative reduced costs.
    int h=J.size(),p=h+1,v=rows.size(),w=v+1;
    vector<vd> b(p+1,vd(w+1));
    vi basic(p),other(w);iota(basic.begin(),basic.end(),w);iota(other.begin(),other.end(),0);
    for(int j=0;j<v;j++){
      for(int i=0;i<h;i++)b[i][j]=-rows[j].val[i];
      b[h][j]=1;
    }
    for(int i=0;i<h;i++)b[i][v]=1;
    b[h][w]=1;b[p][v]=-1;for(int i=0;i<h;i++)b[i][w]=0.000001*(1+((i*193+23)%131));
    for(int step=0;step<500;step++){
      if(b[p][w]>eps){
        for(ll scale:{10LL,100LL,1000LL,1000000LL,1000000000LL}){
          vector<Term> out;
          vector<ll> gains(h);
          for(int i=0;i<p;i++)if(basic[i]<v){
            double raw=b[i][w]*scale; if(!isfinite(raw)||abs(raw)>1e10)return {}; ll f=llround(raw);
            if(f<=0)continue;
            auto &r=rows[basic[i]];
            for(int k=0;k<h;k++)gains[k]+=f*r.val[k];
            out.push_back({r.id,f});
          }
          if(*min_element(gains.begin(),gains.end())>0)return out;
        }
      }
      int in=-1;
      for(int j=0;j<w;j++)if(b[p][j]<-eps &&
        (in<0 || (step<100 ? b[p][j]<b[p][in]-eps : other[j]<other[in])))in=j;
      if(in<0)return {};
      int leave=-1;
      for(int i=0;i<p;i++)if(b[i][in]>eps){
        if(leave<0){leave=i;continue;}
        double diff=b[i][w]/b[i][in]-b[leave][w]/b[leave][in];
        if(diff<-eps || (abs(diff)<eps && basic[i]<basic[leave]))leave=i;
      }
      if(leave<0)return {};
      double c=b[leave][in];b[leave][in]=1;
      for(double& f:b[leave])f/=c;
      for(int i=0;i<=p;i++)if(i!=leave){
        double f=b[i][in];
        if(!f)continue;
        b[i][in]=0;
        for(int j=0;j<=w;j++)b[i][j]-=f*b[leave][j];
      }
      swap(basic[leave],other[in]);
    }
    return {};
  }
};
int main(){
  string g;array<int,4>counts{};
  while(cin>>g){
    Search s;s.read(g);
    for(int u:s.freeSet)s.cut(u);
    int stage=0;
    auto t=s.solve();
    if(t.empty()){
      stage=1;
    }
    if(t.empty()){
      stage=2;
      for(int u=1;u<(1<<s.n);u++)if(!binary_search(s.freeSet.begin(),s.freeSet.end(),u))s.cut(u);
      t=s.solve();
    }
    if(t.empty())stage=3;
    ++counts[stage];
    cout<<g<<" "<<stage;
    for(auto [id,f]:t)cout<<" "<<id<<" "<<f;
    cout<<"\n";
  }
  for(int c:counts)cerr<<c<<" ";
  cerr<<"\n";
  return 0;
}
