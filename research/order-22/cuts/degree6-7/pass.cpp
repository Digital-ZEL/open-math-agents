#include <bits/stdc++.h>
using namespace std;
using U=unsigned;
int pc[32768]; int n,d,F;
#define FOR(x,m) for(U x=(m);x;x&=x-1)
int ix(U t){return __builtin_ctz(t);}
struct Case {
 U a[15]={},J[256],cand[256];int e=0,M=0,L=0,deg[15],b[256];U cover=0;
 void mis(U s,U p,U x,int cost){
  if(!p){
   if(x)return;
   if(L>=256)abort();
   if(pc[s]>=3&&pc[s]<d)J[M++]=s,cover|=s;
   if(cost<18)cand[L]=s,b[L++]=cost;
   return;
  }
  int v=ix(p|x);
  U set=p&(a[v]|1u<<v);
  FOR(y,set){
   int i=ix(y);U z=1u<<i;p^=z;
   mis(s|z,p&~a[i],x&~a[i],cost-deg[i]);
   x|=z;
  }
 }
#include "branch.inc"
 int test(const string& g){
  if((int)g.size()!=1+(n*(n-1)/2+5)/6||g[0]!=n+63)abort();
  for(int i=1,k=0;i<n;i++)for(int j=0;j<i;j++,k++)if((g[1+k/6]-63)&(32>>(k%6)))a[i]|=1<<j,a[j]|=1<<i,e++;
  for(int i=0;i<n;i++){
    deg[i]=pc[a[i]];if(deg[i]>=d)abort();
    if(deg[i]==d-1){
      U r=F^a[i]; FOR(t,a[i])r&=~a[ix(t)];
      if(pc[r]>=d-1)return 1;
      FOR(t,r)if(r&a[ix(t)])return 1;
    }
  }
  mis(0,F,0,e);
  if(cover!=(U)F)return 2;
  int best=INT_MAX,idx=-1;
  for(int i=0;i<L;i++)if(b[i]<best)idx=i,best=b[i];
  if(idx<0)return exact();
  int tot[256]={};int weight[256],high=0;
  for(int r=0;r<4;r++){
   if(r){
    int low=INT_MAX;
    for(int j=0;j<M;j++)weight[j]=1<<max(0,12-(high-tot[j])/2);
    for(int i=0;i<L;i++){
     int val=0;
     for(int j=0;j<M;j++){int k=pc[J[j]&cand[i]];val+=weight[j]*(b[i]+d*min(k,1+pc[J[j]]-k));}
     if(val<low)low=val,idx=i;
    }
   }
   high=0;
   for(int j=0;j<M;j++){int k=pc[J[j]&cand[idx]];high=max(high,tot[j]+=b[idx]+d*min(k,1+pc[J[j]]-k));}
   if(high<18*(r+1))return r==0?3:r==1?4:5;
  }
  return exact();
 }
};
int main(int argc,char **argv){
 ios::sync_with_stdio(false);cin.tie(0);
 n=stoi(argv[1]);if(n!=14&&n!=15)abort();d=21-n;F=(1<<n)-1;
 for(int i=0;i<=F;i++)pc[i]=__builtin_popcount(i);
 string g;long long cnt[10]={};double start=clock();while(getline(cin,g)){Case c;int r=c.test(g);cnt[r]++;if(r==9)cout<<g<<'\n';}
 for(auto x:cnt)cerr<<x<<" ";cerr<<" seconds "<<(clock()-start)/CLOCKS_PER_SEC<<endl;
}
