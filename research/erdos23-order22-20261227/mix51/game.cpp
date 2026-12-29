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
 // Solve a shifted matrix game. Columns are maximal independent sets.
 if(cnt==0){printf("D %d %llu %d 1\n",n,m,K[0]);continue;}
 static double tab[2049][130];
 int basic[2049],col[130];
 int h=K.size();
 constexpr double C=100;
 for(int i=0;i<=cnt;i++){
   basic[i]=h+i;
   for(int j=0;j<h;j++)tab[i][j]=i==cnt?-1:C+data0[i].f[j];
   tab[i][h]=i==cnt?0:1;
 }
 for(int j=0;j<h;j++)col[j]=j;
 for(int iteration=0;;iteration++){
   if(iteration>500)return 3;
   if(tab[cnt][h]*C>=1-1e-10){
     double u[128]={};
     for(int i=0;i<cnt;i++)if(basic[i]<h)u[basic[i]]=tab[i][h]/tab[cnt][h];
     bool found=false;
     for(int den=1;den<=10000&&!found;den++){
       int w[128],num=0;
       for(int k=0;k<h;k++){w[k]=int(u[k]*den+0.5);num+=w[k];}
       if(num!=den)continue;
       bool ok=true;
       for(int i=0;i<cnt;i++){
         int value=0;
         for(int k=0;k<h;k++)value+=data0[i].f[k]*w[k];
         if(value>0){ok=false;break;}
       }
       if(!ok)continue;
       found=true;
       printf("D %d %llu",n,m);
       for(int k=0;k<h;k++)if(w[k])printf(" %d %d",K[k],w[k]);
       puts("");
     }
     if(!found)fprintf(stderr,"unresolved dual %d %llu\n",n,m);
     break;
   }
   int j=min_element(tab[cnt],tab[cnt]+h)-tab[cnt];
   if(tab[cnt][j]>=-1e-11){
     bool found=false;
     for(int den=1;den<=10000&&!found;den++){
       int w[128],num=0;
       for(int k=0;k<h;k++){
         w[k]=col[k]>=h?int(tab[cnt][k]*den/tab[cnt][h]+0.5):0;
         num+=w[k];
       }
       if(num!=den)continue;
       bool ok=true;
       for(int l=0;l<h;l++){
         int value=0;
         for(int k=0;k<h;k++)if(w[k])value+=data0[col[k]-h].f[l]*w[k];
         if(value<=0){ok=false;break;}
       }
       if(!ok)continue;
       found=true;
       printf("P %d %llu",n,m);
       for(int k=0;k<h;k++)if(w[k])printf(" %d %d",data0[col[k]-h].side,w[k]);
       puts("");
     }
     if(!found)fprintf(stderr,"unresolved %d %llu\n",n,m);
     break;
   }
   int r=-1;
   for(int i=0;i<cnt;i++)if(tab[i][j]>1e-10 &&
     (r<0||tab[i][h]*tab[r][j]<tab[r][h]*tab[i][j]))r=i;
   if(r<0)return 4;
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
}
