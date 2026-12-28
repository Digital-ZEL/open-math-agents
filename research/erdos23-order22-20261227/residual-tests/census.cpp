// One pass over supplied graph6 rows. Output survivors for a separate verification.
// Enumerates ALL independent subsets by adjoining vertices in increasing order.
#include <array>
#include <iostream>
#include <string>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <numeric>
using namespace std;
using ll=long long;
int pc(int x){return __builtin_popcount(x);}
int ix(int x){return __builtin_ctz(x);}
struct Instance{
  int n,a,m,full,k,adj[14],d[14],remote[14];
  int independent[16384],gaps[16384],ls[16384],tight[16384],nl,nt;
  int check(const string &g){
    n=g[0]-63;a=21-n;full=(1<<n)-1;
    assert((a==8 || a==7) && (int)g.size()==1+(n*(n-1)/2+5)/6);
    fill_n(adj,n,0);int bit=0;m=0;
    for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)
      if(((g[1+bit/6]-63)>>(5-bit%6))&1)adj[j]|=1<<i,adj[i]|=1<<j,m++;
    if(m<18)return 0;
    k=m-18;int square=0;
    for(int i=0;i<n;i++){
      d[i]=pc(adj[i]);square+=d[i]*d[i];
      if(d[i]>=a)return 1;
    }
    if(m>36)return 2;
    if(2*square>n*k+2*a*m)return 3;
    for(int i=0;i<n;i++){
      int score=0;
      for(int x=adj[i];x;x&=x-1)score+=d[ix(x)];
      if(2*score>k+a*d[i])return 4;
    }
    int len=1;independent[0]=0;gaps[0]=k;
    nt=0;
    for(int i=0;i<n;i++){
      int end=len;
      for(int l=0;l<end;l++)if(!(adj[i]&independent[l])){
        int s=independent[l]|(1<<i),gap=gaps[l]-(2*d[i]-a);
        if(gap<0)return 5;
        independent[len]=s;gaps[len]=gap;
        // For any label J, the discount is at most |J|-1.
        if(gap<a-2 && gap<pc(s)-1)tight[nt++]=len;
        len++;
      }
    }
    for(int l=0;l<len;l++){
      int s=independent[l],u=pc(s),h=n-u;
      if(u>8)return 6;
      if(u<8 && h>6)continue;
      int vol=2*m-(k+a*u-gaps[l]);
      if(vol+(u==8?36:34)>a*h)return 6;
    }
    for(int i=0;i<n;i++){
      int r=full^adj[i];
      for(int x=adj[i];x;x&=x-1)r&=~adj[ix(x)];
      remote[i]=r|(1<<i);
    }
    nl=0;
    for(int l=0;l<len;l++){
      int s=independent[l],b=pc(s);
      if(b<3 || b>=a)continue;
      int left=full^s;
      for(int x=s;x&&left;x&=x-1)left&=~adj[ix(x)];
      if(!left)ls[nl++]=s;
    }
    auto supported=[&](){
      int unionAt[14]={};
      for(int j=0;j<nl;j++)for(int x=ls[j];x;x&=x-1)unionAt[ix(x)]|=ls[j];
      for(int i=0;i<n;i++)if(remote[i]&~unionAt[i])return false;
      return true;
    };
    if(!supported())return 7;
    int count=0;
    for(int j=0;j<nl;j++){
      int t=ls[j],b=pc(t);bool ok=true;
      for(int l=0;l<nt;l++){
        int idx=tight[l],r=pc(t&independent[idx]);
        if(2*r>b+1+gaps[idx]){ok=false;break;}
      }
      if(ok)ls[count++]=t;
    }
    if(count<nl){nl=count;if(!supported())return 8;}
    // Check the actual local covering budget by a bounded choice of labels.
    for(int i=0;i<n;i++){
      int r=remote[i],cap=a-d[i];
      if(pc(r)==1 || pc(r)-1<=cap)continue;
      if(!cover(i,r,cap))return 9;
    }
    return 10;
  }
  bool cover(int i,int r,int cap){
    if(!r)return true;
    if(!cap)return false;
    int need=(1<<i)|(r&-r);
    for(int j=0;j<nl;j++)if((ls[j]&need)==need && cover(i,r&~ls[j],cap-1))return true;
    return false;
  }
};
int main(){
  ios::sync_with_stdio(false);cin.tie(nullptr);
  string g;Instance z;
  ll rows=0,counts[11]={},hist[51][11]={};
  while(cin>>g){
    int a=z.check(g);counts[a]++;hist[z.m][a]++;
    if(a==10)cout<<g<<"\n";
    if(++rows%2000000==0)cerr<<rows<<" rows, "<<counts[10]<<" survivors\n";
  }
  for(int i=0;i<=50;i++)if(accumulate(hist[i],hist[i]+11,0LL)>0){
    cerr<<i;for(ll c:hist[i])cerr<<" "<<c;cerr<<"\n";
  }
  cerr<<"total";for(ll c:counts)cerr<<" "<<c;cerr<<"\n";
}
