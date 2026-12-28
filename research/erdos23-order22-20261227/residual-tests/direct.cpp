// Exhaust multisets of allowed attachments with necessary coverage and degree constraints.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <string>
#include <array>
#include <vector>
using namespace std;
#ifdef NDEBUG
#error Enable assertions
#endif
int pc(int i){return __builtin_popcount(i);}
int ix(int i){return __builtin_ctz(i);}
#define EACH(i,s) for(int zz##i=(s),i;zz##i && (i=ix(zz##i),true);zz##i&=zz##i-1)
using Arr=array<int,14>;
long long graphs,nodes,complete,paid,found;
struct Case{
 int a,n,m,full;
 Arr N{},deg{},capacity{},req{};
 int S[16384],w[16384],dom[16384],cnt;
 vector<int> J;
 int picked[8];
 string g;
 int fee(int j,int s){int b=pc(j&s);return min(b,1+pc(j)-b);}
 bool easy(int s,int lost){
   for(int k=0;k<a;k++){
     lost+=fee(picked[k],s);
     if(lost>=18)return false;
   }
   return true;
 }
 void finish(){
   complete++;
   for(int k=1;k<cnt;k++)if(easy(S[k],m-w[k]))return;
   paid++;
   int cost[16384];cost[0]=m;
   for(int s=1;s<=full;s++){
     int v=ix(s);
     cost[s]=cost[s&(s-1)]-deg[v]+2*pc(N[v]&s);
     if(cost[s]<18&&easy(s,cost[s]))return;
   }
   found++;cout<<g;for(int i=0;i<a;i++)cout<<" "<<picked[i];cout<<endl;
 }
 void visit(int k,int low,Arr cap,Arr r,vector<int> labels){
   nodes++;
   if(k==a){
     for(int i=0;i<n;i++)if(r[i]||cap[i]>a-4)return;
     finish();return;
   }
   int forbidden=0,forced=0;
   for(int i=0;i<n;i++){
     if(!cap[i])forbidden|=1<<i;
     if(cap[i]>a-4+a-k)return;
     if(cap[i]==a-4+a-k || (r[i]&&k+1==a))forced|=1<<i;
   }
   // Branch on the least supported outstanding demand. Earlier alternatives
   // are excluded in the children, but the chosen label can repeat.
   int best=100000,x=-1,y=-1;
   Arr reach{};int viable=0;
   for(int l=low;l<(int)labels.size();l++){
     int t=labels[l];
     if((t&forbidden)||(t&forced)!=forced)continue;
     swap(labels[l],labels[low+viable++]);
     EACH(i,t)reach[i]|=t;
   }
   if(!viable)return;
   for(int i=0;i<n;i++){
     if(r[i]&~reach[i])return;
     if(r[i]&&cap[i]==1){
        bool ok=false;
        for(int l=low;l<low+viable;l++)if((labels[l]&(r[i]|(1<<i)))==(r[i]|(1<<i))){ok=true;break;}
        if(!ok)return;
     }
     EACH(j,r[i]){
       int t=(1<<i)|(1<<j),b=0;
       for(int l=low;l<low+viable&&b<best;l++)b+=(labels[l]&t)==t;
       if(b<best){best=b;x=i;y=j;}
       if(best==1)break;
     }
     if(best==1)break;
   }
   int mask=x<0?0:(1<<x)|(1<<y);
   int limit=low+viable;
   labels.resize(limit);
   for(int l=low;l<limit;l++){
     int t=labels[l];
     if((t&mask)!=mask)continue;
     swap(labels[low],labels[l]);
     Arr c=cap,h=r;
     EACH(i,t){--c[i];h[i]&=~t;}
     picked[k]=t;
     visit(k+1,low,c,h,labels);

     low++;
   }
 }
 void run(){
   graphs++;n=g[0]-63;a=21-n;full=(1<<n)-1;m=0;
   assert(a==7||a==8);
   int bit=0;
   for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)
     if((g[1+bit/6]-63)>>(5-bit%6)&1)N[j]|=1<<i,N[i]|=1<<j,m++;
   cnt=1;S[0]=w[0]=dom[0]=0;
   for(int i=0;i<n;i++){
     deg[i]=pc(N[i]);capacity[i]=a-deg[i];req[i]=full^N[i];
     EACH(j,N[i])req[i]&=~N[j];
     req[i]|=1<<i;
     int h=cnt;
     for(int l=0;l<h;l++)if(!(S[l]&N[i])){
       int t=S[l]|(1<<i);
       S[cnt]=t;w[cnt]=w[l]+deg[i];dom[cnt]=dom[l]|N[i];
       if((dom[cnt]|t)==full&&pc(t)>=3&&pc(t)<a)J.push_back(t);
       ++cnt;
     }
   }
   visit(0,0,capacity,req,J);
 }
};
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 string g;while(cin>>g){Case z;z.g=g;z.run();}
 cerr<<graphs<<" "<<nodes<<" "<<complete<<" "<<paid<<" "<<found<<endl;
}
