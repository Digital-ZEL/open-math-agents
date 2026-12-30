#include <set>
#include <array>
#include <omp.h>
#include <algorithm>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using Mask=unsigned __int128;
using Row=array<int,13>;
vector<int> independent[5];
vector<Row> maps;
int image(int m,const Row& p){
 int r=0;for(int i=0;i<13;i++)if(m>>i&1)r|=1<<p[i];return r;
}
using Vec = signed char __attribute__((vector_size(32)));
Vec table[8192];
vector<Row> z;
int sizeLink;
long long hist[2705]{};
void states(){
 for(auto p:maps){
  Row v;v.fill(-1);
  for(int i:{2,5,8,9,11,12})v[p[i]]=1;
  v[p[6]]=0;
  Row neg;for(int j=0;j<13;j++)neg[j]=-v[j];
  if(v<neg)z.push_back(v);
 }
 assert(z.size()==26);
 for(int m=0;m<8192;m++)for(int k=0;k<26;k++)for(int j=0;j<13;j++)
  if(m>>j&1)table[m][k]+=z[k][j];
}
// Each lane holds one complementary pair. Partial sums have magnitude at most L.
void score(const Row &rows){
 int gain=0,peak=0;
 for(auto &v:z){
   Vec x{};
   for(int i=0;i<13;i++)x+=table[rows[i]]*(signed char)v[i];
   int m=0;
   for(int k=0;k<26;k++)m=max(m,abs(int(x[k])));
   gain+=2*m;
   peak=max(peak,m);
 }
 int val=52*sizeLink-gain;
 #pragma omp atomic
 hist[val]++;
 if(val>1546){
   #pragma omp critical
   {
    cout<<val<<" "<<peak;
    for(int x:rows)cout<<" "<<x;
    cout<<"\n";
   }
 }
}

struct Task{
 Mask allowed[13][13][8192]{};
 Row r,c,rows{},col{};
 vector<Row> left,right;
 long long nodes=0,solutions=0;
 void search(int i){
  nodes++;
  if(i==13){
   for(auto &p:left)for(auto &q:right){
    for(int k=0;k<13;k++){
     int x=image(rows[p[k]],q);
     if(x<rows[k])return;
     if(x>rows[k])break;
    }
   }
   solutions++;
   score(rows);
   return;
  }
  // Intersection over columns of rows giving an extendable next prefix.
  Mask ok=~Mask(0);
  for(int j=0;j<13;j++){ok&=allowed[i][j][col[j]];if(!ok)return;}
  while(ok){
   int k=(unsigned long long)ok?__builtin_ctzll(ok):64+__builtin_ctzll(ok>>64);
   ok&=ok-1;
   int x=independent[r[i]][k];
   if(i==0){
    bool skip=false;for(auto &p:right)if(image(x,p)<x)skip=true;
    if(skip)continue;
   }
   rows[i]=x;
   for(int j=0;j<13;j++)col[j]|=((x>>j)&1)<<i;
   search(i+1);
   for(int j=0;j<13;j++)col[j]&=~(1<<i);
  }
 }
 void setup(Row a,Row b){
  r=a;c=b;
  for(auto &p:maps){
   bool l=true,h=true;
   for(int i=0;i<13;i++){l&=r[i]==r[p[i]];h&=c[i]==c[p[i]];}
   if(l)left.push_back(p);
   if(h)right.push_back(p);
  }
  for(int i=0;i<13;i++)for(int j=0;j<13;j++){
   Mask bits[2]={};
   int k=0;for(int x:independent[r[i]])bits[x>>j&1]|=Mask(1)<<k++;
   for(int x:independent[c[j]])allowed[i][j][x% (1<<i)]|=bits[x>>i&1];
  }
  search(0);

 }
};
int main(int argc,char**argv){
 assert(argc==2);int deficit=52-stoi(argv[1]);assert(deficit>=0 && deficit<=4);
 for(int a:{1,5,8,12})for(int b=0;b<13;b++){
  Row p;for(int i=0;i<13;i++)p[i]=(a*i+b)%13;maps.push_back(p);
 }
 for(int x=0;x<8192;x++){
  bool good=true;
  for(int i=0;i<13;i++)if(x>>i&1)for(int a:{1,5})if(x>>((i+a)%13)&1)good=false;
  if(good){int n=__builtin_popcount(x);assert(n<=4);independent[n].push_back(x);}
 }
 for(auto &s:independent)assert(s.size()<128);

 states();sizeLink=52-deficit;
 // Translate one missing degree unit to zero, distribute the rest with repetitions.
 set<Row> reps;
 for(int i=0;i<13;i++)for(int j=0;j<13;j++)for(int l=0;l<13;l++){
   Row a;a.fill(4);
   if(deficit>=1)a[0]--;
   if(deficit>=2)a[i]--;
   if(deficit>=3)a[j]--;
   if(deficit>=4)a[l]--;
   Row best=a;
   for(auto &p:maps){
    Row q;for(int k=0;k<13;k++)q[k]=a[p[k]];
    best=max(best,q);
   }
   reps.insert(best);
 }
 vector<Row> d(reps.begin(),reps.end());
 cerr<<"degree patterns "<<d.size()<<"\n";
 #pragma omp parallel for schedule(dynamic)
 for(int k=0;k<int(d.size()*d.size());k++){
   auto t=new Task;t->setup(d[k/d.size()],d[k%d.size()]);delete t;
 }
 long long count=0;
 for(int k=0;k<=2704;k++)if(hist[k]){cerr<<k<<" "<<hist[k]<<"\n";count+=hist[k];}
 cerr<<"total "<<count<<"\n";
}
