// C++17. Cells 0..n run backwards along the route. New cells have negative indices.
// Ports are consecutive cyclically. mate stores both directions of every known link.
#include <cstdlib>
#include <cstdio>
#include <algorithm>
#include <cassert>
using namespace std;
constexpr int N=9*17, O=6;
int mate[N], n, cnt, opts[8], L;
bool seen[N], bad[N];
int at(int i,int x){return (i+O)*9+(x+9)%9;}
// For every simple path from the pending port, forbid its endpoint if
// closing this path by one edge would give a power-of-two cycle.
void dfs(int p,int len){
 if((len+1>=4)&&!(len&(len+1)))bad[p]=true;
 seen[p]=true;
 int x=p%9;
 for(int q:{p-x+(x+1)%9,p-x+(x+8)%9,mate[p]})
  if(q>=0&&!seen[q])dfs(q,len+1);
 seen[p]=false;
}
void linkup(int u,int v){assert(mate[u]<0&&mate[v]<0);mate[u]=v;mate[v]=u;}
int todo[24];
// Explore pending ports in stack order. A true return witnesses a surviving leaf.
// m counts distinct off-route cells. Keep both overwritten slots across recursion.
bool solve(int top,int m){
 cnt++;
 if(!top)return true;
 int u=todo[--top],i=u/9-O;
 auto next=[&](int v,int mm){
  int j=v/9-O,b=v%9;
  if(!i&&j<0){
   int saved=todo[top+1];todo[top]=at(j,b+1);todo[top+1]=at(j,b-1);
   bool ok=solve(top+2,mm);todo[top]=u;todo[top+1]=saved;return ok;
  }
  return solve(top,mm);
 };
 if(mate[u]>=0)return next(mate[u],m);
 bool blocked[N];
 fill(bad,bad+N,false);
 dfs(u,0);
 copy(bad,bad+N,blocked);
 // From an off-route cell only the suffix can be reached. From cell zero
 // include all previously seen off-route cells and one new representative.
 for(int j=i?0:-m-1;j<=n;j++)if(i!=j)
  for(int y=0;y<(j< -m?1:9);y++){
   int v=at(j,y);
   if(mate[v]>=0||blocked[v])continue;
   linkup(u,v);
   if(next(v,max(m,-j)))return true;
   mate[u]=mate[v]=-1;
  }
 return false;
}
int cases;
// Enumerate all suffixes with the prior exit at 0 and entry at d in each cell.
void route(int i){
 if(i==n){
  cases++;
  for(int k=0;k<L;k++)todo[k]=at(0,1+opts[k]);
  if(solve(L,0)){
   printf("FAIL n=%d\n",n);
   for(int u=0;u<N;u++)if(mate[u]>u)printf("%d.%d-%d.%d ",u/9-O,u%9,mate[u]/9-O,mate[u]%9);
   puts("");exit(1);
  }
  return;
 }
 for(int d=1;d<=4;d++)if((i%2&&d>=2&&d<=3)||(!(i%2)&&d==1)){
  int u=at(i,d),v=at(i+1,0);
  linkup(u,v);route(i+1);mate[u]=mate[v]=-1;
 }
}
int main(){
 fill(mate,mate+N,-1);
 for(int d:{2,-2,3,-3})opts[L++]=d;
 for(n=0;n<=9;n++){
  cases=cnt=0;route(0);printf("%d %d %d\n",n,cases,cnt);fflush(stdout);
 }
}
