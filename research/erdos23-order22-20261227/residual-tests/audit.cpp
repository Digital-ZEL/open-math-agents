// Independent check of the family stage. Fixed order of label types and
// multiplicities. No rare-pair branching and no floating point.
#include <algorithm>
#include <cassert>
#include <vector>
#include <iostream>
#include <string>
#include <cstdint>
using namespace std;
#ifdef NDEBUG
#error Assertions required
#endif
int pop(int x){return __builtin_popcount(x);}
long long graphs,nodes,full,finalists;
struct Audit{
 string g;
 int n,a,m,N[14]={},d[14],limit,cap[14],reach[14]={},required[14],used[8];
 vector<int> freeSets,rows,gap,weights;
 vector<vector<pair<int,int>>> discounts,deadline;
 vector<int> last;
 void visit(int pos,int k){
   nodes++;
   if(k==a){
     for(int i=0;i<n;i++)if(cap[i]>a-4||(required[i]&~reach[i]))return;
     full++;
     for(int z=0;z<(int)freeSets.size();z++){
        int cost=m-weights[z];
        for(int i=0;i<a;i++){
           int b=pop(used[i]&freeSets[z]);
           cost+=min(b,1+pop(used[i])-b);
        }
        if(cost<=17)return;
     }
     finalists++;
     vector<int> u(used,used+a);sort(u.begin(),u.end());
     cout<<g;for(int j:u)cout<<" "<<j;cout<<"\n";
     return;
   }
   if(pos==int(rows.size()))return;
   int t=rows[pos],maxCopies=a-k,minCopies=0;
   for(auto [i,j]:deadline[pos])if(!(reach[i]>>j&1)){minCopies=1;break;}
   for(int i=0;i<n;i++){
      if(cap[i]>a-4+a-k)return;
      if(t>>i&1){
        maxCopies=min(maxCopies,cap[i]);
        if(last[i]==pos)minCopies=max(minCopies,cap[i]-(a-4));
      }
   }
   for(auto [z,v]:discounts[pos])maxCopies=min(maxCopies,gap[z]/v);
   if(minCopies>maxCopies)return;
   if(!minCopies)visit(pos+1,k);
   if(!maxCopies)return;
   int old[14];
   for(int i=0;i<n;i++)if(t>>i&1){old[i]=reach[i];reach[i]|=t;}
   for(int r=1;r<=maxCopies;r++){
      used[k+r-1]=t;
      for(int i=0;i<n;i++)cap[i]-=t>>i&1;
      for(auto [z,v]:discounts[pos])gap[z]-=v;
      if(r>=minCopies)visit(pos+1,k+r);
   }
   for(int i=0;i<n;i++)if(t>>i&1){cap[i]+=maxCopies;reach[i]=old[i];}
   for(auto [z,v]:discounts[pos])gap[z]+=v*maxCopies;
 }
 void run(){
   graphs++;n=g[0]-63;a=21-n;limit=(1<<n)-1;m=0;
   assert(n==13||n==14);
   for(int j=1;j<n;j++)for(int i=0;i<j;i++){
      int p=j*(j-1)/2+i;
      if((g[p/6+1]-63)&(32>>(p%6))){N[j]+=1<<i;N[i]+=1<<j;m++;}
   }
   for(int i=0;i<n;i++){
      d[i]=pop(N[i]);cap[i]=a-d[i];required[i]=1<<i;
      for(int j=0;j<n;j++)if(!(N[i]>>j&1)&&!(N[i]&N[j]))required[i]|=1<<j;
   }
   for(int s=limit;s;s--){
      int cover=0,w=0;
      for(int t=s;t;t&=t-1){
        int i=__builtin_ctz(t);cover|=N[i];w+=d[i];if(cover&s)break;
      }
      if(cover&s)continue;
      if((cover|s)==limit&&pop(s)>=3&&pop(s)<a)rows.push_back(s);
      int slack=m-18+a*pop(s)-2*w;
      if(slack<0)return;
      freeSets.push_back(s);gap.push_back(slack);weights.push_back(w);
   }
   for(int j:rows){
     vector<pair<int,int>> disc;
     for(int z=0;z<(int)freeSets.size();z++){
        int v=2*pop(j&freeSets[z])-1-pop(j);
        if(v>0)disc.push_back({z,v});
     }
     discounts.push_back(disc);
   }
   deadline.resize(rows.size());last.resize(n);
   for(int i=0;i<n;i++)for(int j=i;j<n;j++)if(required[i]>>j&1){
      int k=int(rows.size())-1;
      while(k>=0&&!((rows[k]>>i)&(rows[k]>>j)&1))--k;
      if(k<0)return;
      if(i==j)last[i]=k;
      deadline[k].push_back({i,j});
   }
   visit(0,0);
 }
};
int main(){
 string g;while(cin>>g){Audit u;u.g=g;u.run();}
 cerr<<graphs<<" "<<nodes<<" "<<full<<" "<<finalists<<endl;
}
