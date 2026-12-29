#include <algorithm>
#include <cstdio>
#include <vector>
#include <cstdint>
using namespace std;
using Mask=unsigned long long;
Mask crossmask[2048];
struct Cut {int side; int8_t f[128];};
static Cut data0[2048];
struct Move {
 int chosen[3]={}, unused=0;
 int gain(int s)const{
  int v=unused;
  for(int x:chosen)v+=__builtin_popcount(x&s);
  return v;
 }
};
template<class T>
T cheapest(int k,int D,const vector<int>&sets,T *prices,T total,Move &answer){
 T cost[12]={};
 int id[12]={};
 for(int i=1;i<=11;i++)cost[i]=100000000;
 for(int x:sets){
  T v=0; int size=__builtin_popcount(x);
  for(int z=x;z;z&=z-1)v+=prices[__builtin_ctz(z)];
  if(v<cost[size]){cost[size]=v;id[size]=x;}
 }
 T opt=D*total;
 answer=Move{};answer.unused=D;
 for(int a=0;a<=min(D,11);a++)for(int b=0;b<=min(D-a,11);b++)
 for(int c=0;c<=(k==2?0:min(D-a-b,11));c++){
  T v=cost[a]+cost[b]+cost[c]+total*(D-a-b-c);
  if(v<opt){opt=v;answer=Move{{id[a],id[b],id[c]},D-a-b-c};}
 }
 return opt;
}
int main(){
 for(int s=0;s<2048;s++)for(int j=0;j<11;j++)for(int i=0;i<j;i++)
 if(((s>>i)^(s>>j))&1)crossmask[s]|=1ULL<<(j*(j-1)/2+i);
 int n; Mask m;
 while(scanf("%d%llu",&n,&m)==2){
 if((n!=13 && n!=14) || m>=(1ULL<<55))return 2;
 int a=21-n,b=n-4;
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
 int k=n-11,D=14+n-__builtin_popcountll(m)-(n==13?1:2);
 if(D<0||D>11*k)continue;
 int cnt=0;
 for(int s=1;s<2048;s++){
 int z=__builtin_popcountll(m&crossmask[s])-b;
 if(z+D<=0)continue;
 auto &d=data0[cnt];d.side=s;
 bool good=false;
 for(unsigned i=0;i<K.size();i++){
 int x=K[i];
 int w=z-a*min(__builtin_popcount(x&s),n-10+__builtin_popcount(x&~s));
 d.f[i]=w;
 if(w+D>0)good=true;
 }
 if(good)cnt++;
 }
 if(!cnt){printf("%d %llu %d 1 0 0 0\n",n,m,K[0]);continue;}
 static double tab[2049][130];
 int basic[2049],col[130],sample[128],dummy;Move moves[128];
 int h=1;sample[0]=0;moves[0].unused=D;
 constexpr double C=100;
 while(h<128){
 for(int i=0;i<=cnt;i++){
   basic[i]=h+i;
   auto &d=data0[i];
   for(int j=0;j<h;j++)tab[i][j]=i==cnt?-1:C+d.f[sample[j]]+moves[j].gain(d.side);
   tab[i][h]=i==cnt?0:1;
 }
 for(int j=0;j<h;j++)col[j]=j;
 for(int iteration=0;;iteration++){
   if(iteration>500)goto done;
   if(tab[cnt][h]*C>=1-1e-10){
     double u[128]={};
     for(int i=0;i<cnt;i++)if(basic[i]<h)u[basic[i]]=tab[i][h]/tab[cnt][h];
     for(int den=1;den<=10000;den++){
       int w[128],num=0;
       for(int k=0;k<h;k++){w[k]=int(u[k]*den+0.5);num+=w[k];}
       if(num!=den)continue;
       bool ok=true;
       for(int i=0;i<cnt;i++){
         int value=0;
         for(int k=0;k<h;k++)if(w[k])value+=(data0[i].f[sample[k]]+moves[k].gain(data0[i].side))*w[k];
         if(value>0){ok=false;break;}
       }
       if(!ok)continue;
       printf("%d %llu",n,m);
       for(int k=0;k<h;k++)if(w[k])printf(" %d %d %d %d %d",K[sample[k]],w[k],moves[k].chosen[0],moves[k].chosen[1],moves[k].chosen[2]);
       puts("");goto done;
     }
     goto done;
   }
   int j=min_element(tab[cnt],tab[cnt]+h)-tab[cnt];
   if(tab[cnt][j]>=-1e-11){
     double fee[128]={},cover[11]={};
     for(int l=0;l<h;l++)if(col[l]>=h){
       auto &d=data0[col[l]-h];double w=tab[cnt][l];
       for(int t=0;t<int(K.size());t++)fee[t]+=w*d.f[t];
       for(int t=0;t<11;t++)cover[t]+=w*(d.side>>t&1);
     }
     int worst=min_element(fee,fee+K.size())-fee;
     double gain=cheapest(k,D,I,cover,tab[cnt][h],moves[h]);
     if(fee[worst]+gain<=1e-10){sample[h]=worst;h++;break;}
     for(int den=1;den<=10000;den++){
       int w[128]={},num=0,f[128]={},c[11]={};
       for(int l=0;l<h;l++)if(col[l]>=h){w[l]=int(tab[cnt][l]*den/tab[cnt][h]+0.5);num+=w[l];}
       if(num!=den)continue;
       for(int l=0;l<h;l++)if(w[l]){
         auto &d=data0[col[l]-h];
         for(int t=0;t<int(K.size());t++)f[t]+=w[l]*d.f[t];
         for(int t=0;t<11;t++)c[t]+=w[l]*(d.side>>t&1);
       }
       Move mv;int plus=cheapest(k,D,I,c,den,mv);
       
       if(*min_element(f,f+K.size())+plus<=0)continue;
       printf("%d %llu",n,m);
       for(int l=0;l<h;l++)if(w[l])printf(" %d %d",data0[col[l]-h].side,w[l]);
       puts("");goto done;
     }
     goto done;
   }
   int r=-1;
   for(int i=0;i<cnt;i++)if(tab[i][j]>1e-10 &&
     (r<0||tab[i][h]*tab[r][j]<tab[r][h]*tab[i][j]))r=i;
   if(r<0)goto done;
   double z=1/tab[r][j];
   for(int l=0;l<=h;l++)tab[r][l]*=z;
   tab[r][j]=z;
   for(int i=0;i<=cnt;i++)if(i!=r){
     double v=tab[i][j];
     for(int l=0;l<=h;l++)tab[i][l]-=v*tab[r][l];
     tab[i][j]=-v*z;
   }
   swap(col[j],basic[r]);
 }
 }
 done:;
 }
}
