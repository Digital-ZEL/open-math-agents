#include <cstdio>
#include <vector>
#include <algorithm>
using namespace std;
using U=unsigned long long;
int main(){
 U cross[1024]={},m;
 for(int s=0;s<1024;s++)for(int j=0;j<11;j++)for(int i=0;i<j;i++)
 if(((s>>i)^(s>>j))&1)cross[s]|=1ULL<<(j*(j-1)/2+i);
 int n;
 while(scanf("%d%llu",&n,&m)==2){
 if((n!=13 && n!=14)||m>>55)return 1;
 int a=21-n,b=14+n,k=n-11,bonus=b-__builtin_popcountll(m)-k*(k-1)/2;
 if(bonus<=0)continue;
 vector<int>I={0};
 for(int j=0;j<11;j++){
 int prior=(m>>(j*(j-1)/2))&((1<<j)-1);
 for(int r=I.size()-1;r>=0;r--)if(!(I[r]&prior))I.push_back(I[r]|(1<<j));
 }
 for(int s=1;s<1024;s++){
 int c=__builtin_popcountll(m&cross[s]);
 if(2*(b-c)>=36+bonus)continue;
 int fees[12];fill(fees,fees+12,-1);
 for(int u:I){
 int i=__builtin_popcount(u&s),j=__builtin_popcount(u&~s);
 int x=min(i,j+k+1),y=min(j,i+k+1);
 fees[x]=max(fees[x],y);
 }
 // Every feasible ratio p/q lies in the intersection of strict intervals.
 int lo=0,ld=1,hi=1,hd=0;
 for(int x=0;x<12;x++)if(fees[x]>=0){
  for(int side=0;side<2;side++){
   int A=b-c-18+a*x-(side?bonus:0),B=b-c-18+a*fees[x]-(side?0:bonus);
   // A*p+B*q < 0
   if(A>=0 && B>=0){hi=0;hd=1;}
   else if(A<0 && B>0 && B*ld>lo*(-A)){lo=B;ld=-A;}
   else if(A>0 && B<0 && (-B)*hd<hi*A){hi=-B;hd=A;}
  }
 }
 if(lo*hd<hi*ld){
  int p=lo+hi,q=ld+hd,z=0;
  for(int x=0;x<12;x++)if(fees[x]>=0)z=max(z,x*p+q*fees[x]);
  if((p+q)*(b-c)+a*z>=18*(p+q)+bonus*min(p,q))return 3;
  printf("%d %llu %d %d %d %d %d %d\n",n,m,s,c,p,q,z,bonus);break;
 }
 }
 }
}
