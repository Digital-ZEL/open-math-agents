// Enumerate minimum-degree obligations in a two-terminal fragment.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <cassert>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr Mask bit(int x){return Mask(1)<<x;}
int cap,orderChoice=0;
Mask adj[48];
uint64_t nodes,checks[48];
int nextbit(Mask &m){int x=__builtin_ctzll(m); m&=m-1; return x;}
int sizeOf(Mask m){return __builtin_popcountll(m);}
bool path(int x,int y,Mask seen,int n){
 if(n==1)return adj[x]&bit(y);
 Mask m=adj[x]&~seen&~bit(y);
 if(n==2)return m&adj[y];
 while(m){int u=nextbit(m);if(path(u,y,seen|bit(u),n-1))return true;}
 return false;
}
bool access(int x,Mask seen,int dist,Mask &lengths){
 if(x==1){
    for(int p=4;p<2*cap;p*=2)
      if(dist==p-dist || (dist<p && (lengths&bit(p-dist))))return true;
    lengths|=bit(dist);
    return false;
 }
 Mask m=adj[x]&~seen;
 while(m){int u=nextbit(m);if(access(u,seen|bit(u),dist+1,lengths))return true;}
 return false;
}
bool forbidden(int x,int y,int n){
 for(int p=4;p<=n;p*=2)if(path(x,y,bit(x),p-1))return true;
 Mask lengths=0;
 return adj[0] && adj[1] && access(0,1,0,lengths);
}
void visit(int n);
void extend(int n,int v,int need,int lo){
 if(need==0){visit(n);return;}
 for(int j=lo;j<=n && j<cap;j++){
   if(j==v || (adj[v]&bit(j)))continue;
   adj[v]|=bit(j);adj[j]|=bit(v);
   if(j==n || !forbidden(v,j,n))extend(n+(j==n),v,need-1,j+1);
   adj[v]^=bit(j);adj[j]^=bit(v);
 }
}
void visit(int n){
 ++nodes;++checks[n];
 int v=-1,priority=-100000;
 for(int i=2;i<n;i++){
    int d=sizeOf(adj[i]);if(d>=3)continue;
    int rank= orderChoice==0?-i:orderChoice==1?i:orderChoice==2?100*d-i:orderChoice==3?100*d+i:orderChoice==4?-100*d-i:-100*d+i;
    if(rank>priority){priority=rank;v=i;}
 }
 if(v==-1){
    cerr<<"Candidate order "<<n<<" at node "<<nodes<<"\n";
    for(int i=0;i<n;i++){for(int j=i+1;j<n;j++)if(adj[i]&bit(j))cerr<<i<<"-"<<j<<" ";}
    cerr<<"\n";exit(2);
 }
 extend(n,v,3-sizeOf(adj[v]),0);
}
int main(int argc,char**argv){
 cap=argc>1 ? atoi(argv[1]) : 23;
 if(cap<3 || cap>23)return 1;
 if(argc>2)orderChoice=atoi(argv[2]);
 visit(3);cout<<"no candidates at cap "<<cap<<" rank "<<orderChoice<<" nodes "<<nodes<<"\n";
 for(int j=3;j<=cap;j++){cout<<j<<":"<<checks[j]<<" ";}
 cout<<"\n";
}
