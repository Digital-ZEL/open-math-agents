#include <algorithm>
#include <cstdio>
#include <vector>
#include <cstdint>
using namespace std;
using Mask=unsigned long long;
Mask crossmask[2048];
struct Cut {int side,worst; int8_t f[128]; Mask bad[2];};
static Cut data0[2048];
int main(){
 for(int s=0;s<2048;s++)for(int j=0;j<11;j++)for(int i=0;i<j;i++)
 if(((s>>i)^(s>>j))&1)crossmask[s]|=1ULL<<(j*(j-1)/2+i);
 int n; Mask m;
 while(scanf("%d%llu",&n,&m)==2){
 if((n!=13 && n!=14) || m>=(1ULL<<55))return 2;
 int a=21-n,b=n-4;
 if(__builtin_popcountll(m)<=b+a/2)continue;
 int adj[11]={};
 vector<int> I={0},K;
 for(int j=0;j<11;j++){
 int prior=(m>>(j*(j-1)/2))&((1<<j)-1);
 adj[j]=prior;
 for(int i=0;i<j;i++)if(prior>>i&1)adj[i]|=1<<j;
 for(int k=I.size()-1;k>=0;k--)if(!(I[k]&prior))I.push_back(I[k]|(1<<j));
 }
 for(int u:I){
 int v=u;for(int j=0;j<11;j++)if(u>>j&1)v|=adj[j];
 if(v==2047)K.push_back(u);
 }
 if(K.empty()||K.size()>128)return 1;
 int cnt=0;
 for(int s=1;s<2048;s++){
 int z=__builtin_popcountll(m&crossmask[s])-b;
 if(z<=0)continue;
 auto &d=data0[cnt]; d.side=s;d.worst=0;d.bad[0]=d.bad[1]=0;
 bool good=false;
 for(unsigned i=0;i<K.size();i++){
 int x=K[i];
 int w=z-a*min(__builtin_popcount(x&s),n-10+__builtin_popcount(x&~s));
 d.f[i]=w;if(w<d.f[d.worst])d.worst=i;
 if(w<=0)d.bad[i/64]|=1ULL<<(i%64);else good=true;
 }
 if(good)cnt++;
 }
 for(int j=0;j<cnt;j++){
 auto &d=data0[j];
 for(int k=0;k<j;k++){
 auto &e=data0[k];
 if((d.bad[0]&e.bad[0])|(d.bad[1]&e.bad[1]))continue;
 int l=d.worst,r=e.worst;
 if(d.f[l]*e.f[r]>=e.f[l]*d.f[r] && d.f[l]<=0 && e.f[r]<=0)continue;
 int lo=0,ld=1,hi=1,hd=0;
 for(unsigned i=0;i<K.size();i++){
 int x=d.f[i],y=e.f[i];
 if(y<=0 && -y*ld>lo*x){lo=-y;ld=x;}
 if(x<=0 && (hd==0||y*hd<hi*(-x))){hi=y;hd=-x;}
 if(lo*hd>=hi*ld)break;
 }
 if(lo*hd>=hi*ld)continue;
 printf("%d %llu %d %d %d %d\n",n,m,d.side,e.side,lo+hi,ld+hd);
 goto done;
 }
 }
 done:;
 }
}
