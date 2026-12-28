// A finite search for eleven residual edges without saturation.
// Compile with g++ -O3 -std=c++17 hits.cpp -o peak. Input: one graph per line of bases.txt.
// Each integer is an adjacency mask. Bits 0..7 label the eight remaining vertices.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
#ifdef NDEBUG
#error Enable assertions
#endif
using Vec=array<int,8>;
using Side=array<int,6>;

int pc(int u){return __builtin_popcount((unsigned)u);}
int sum(const Vec& w,int S){
 int v=0;while(S){int i=__builtin_ctz(S); S&=S-1; v+=w[i];}return v;
}
struct Stats{
 long long bases=0,states=0,left=0,right=0,pairs=0,completed=0;
 void show(int m)const{cout<<m<<" "<<bases<<" "<<states<<" "<<left<<" "<<right<<" "<<pairs<<" "<<completed<<endl;}
};
struct Search{
 Vec D,d,a,b;
 int m,len,cut[256];
 vector<int> independent;
 Stats& stats;
 Search(Vec g,Stats& s):D(g),stats(s){
   for(int i=0;i<8;i++) d[i]=pc(D[i]);
   m=sum(d,255)/2;len=28-m;
 }
 // Each neighborhood row on one side covers an independent subset of D.
 // Rows are sorted by size then mask. Repetition and empty rows are allowed.
 vector<Side> sides(Vec cap,const Vec& opposite){
   vector<int> rows;
   for(int P:independent){
     if(pc(P)+sum(d,P)>13 || (m==11 && pc(P)>4))continue;
     bool good=true;
     for(int i=0;i<8;i++)if((P>>i&1)&&opposite[i]>pc(P))good=false;
     if(good)rows.push_back(P);
   }
   Side line{};
   vector<Side> result;
   auto build=[&](auto&& self,int j,int low,int rem)->void{
     if(j==6){
       if(rem)return;
       result.push_back(line);return;
     }
     int need=0,deny=0;
     for(int i=0;i<8;i++){
       if(cap[i]>6-j)return;
       if(cap[i]==6-j)need|=1<<i;
       if(!cap[i])deny|=1<<i;
     }
     for(int r=low;r<(int)rows.size();r++){
       int P=rows[r],t=pc(P);
       if(t*(6-j)>rem)break;
       if((need&P)!=need || (deny&P))continue;
       line[j]=P;
       for(int i=0;i<8;i++)cap[i]-=(P>>i)&1;
       self(self,j+1,r,rem-t);
       for(int i=0;i<8;i++)cap[i]+=(P>>i)&1;
     }
   };
   build(build,0,0,len);
   return result;
 }
 void complete(const Side& L,const Side& R){
   // Each intersecting opposite row forces a nonedge.
   int hit[6]={};
   for(int i=0;i<6;i++){
     int cnt=0;
     for(int j=0;j<6;j++)if(L[i]&R[j]){cnt++;hit[j]++;}
     if(cnt>pc(L[i]))return;
   }
   for(int j=0;j<6;j++)if(hit[j]>pc(R[j]))return;
   stats.completed++;
 }
 void capacities(int i,int remaining){
   if(i==8){
     if(remaining || a>b)return;
     for(int S=0;S<256;S++){
       if(cut[S]+abs(sum(a,S)-sum(b,S))>10)return;
     }
     stats.states++;
     auto L=sides(a,b);
     
     auto R=sides(b,a);
     stats.left+=L.size();stats.right+=R.size();stats.pairs+=(long long)L.size()*R.size();
     for(auto& l:L)for(auto& r:R)complete(l,r);
     return;
   }
   for(int c=0;c<=min(remaining,7-d[i]);c++){
     a[i]=c;b[i]=7-d[i]-c;if(a[i]>6||b[i]>6)continue;
     bool ok=true;
     for(int j=0;j<i;j++)if(D[i]>>j&1)if(a[i]+a[j]>6||b[i]+b[j]>6)ok=false;
     if(ok)capacities(i+1,remaining-c);
   }
 }
 void run(){
   stats.bases++;
   for(int S=0;S<256;S++){
     int v=0;for(int i=0;i<8;i++)if(S>>i&1)v+=pc(S&D[i]);
     cut[S]=sum(d,S)-v;
     if(7*pc(S)>47+v || cut[S]+pc(S)%2>10)return;
     if(v==0 && pc(S)<=6)independent.push_back(S);
   }
   stable_sort(independent.begin(),independent.end(),[](int i,int j){return pc(i)<pc(j);});
   capacities(0,len);
 }
};
int main(){
 Vec t;int lo=11,hi=11;
 Stats st[13];
 assert(5<=lo&&lo<=hi&&hi<=11);
 int n=0;
 while(cin>>t[0]){
   for(int i=1;i<8;i++)if(!(cin>>t[i]))abort();
   for(int i=0;i<8;i++){
    assert(0<=t[i]&&t[i]<256&&!(t[i]>>i&1));
    for(int j=0;j<8;j++)if(t[i]>>j&1)assert((t[j]>>i&1)&&!(t[i]&t[j]));
   }
   n++;
   int m=0;for(int v:t)m+=pc(v);m/=2;
   if(lo<=m && m<=hi)Search(t,st[m]).run();
 }
 assert(n==410);
 cout<<"m bases states left right products compatible"<<endl;
 st[11].show(11);
 assert(st[11].pairs==15214 && st[11].completed==0);
}
