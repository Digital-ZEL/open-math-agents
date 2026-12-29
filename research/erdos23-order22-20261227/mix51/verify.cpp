// Verify the negative certificates by integer arithmetic, independently of the game solver.
// The caller checks coverage and the separate positive certificates.
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <cstdint>
using namespace std;
using U=uint64_t;
int main(){
 string line;
 int checked=0;
 while(getline(cin,line)){
   istringstream in(line);
   char kind; int n; U m;
   if(!(in>>kind>>n>>m)||(n!=13&&n!=14)||m>>55)return 1;
   if(kind=='P')continue;
   if(kind!='D')return 2;
   vector<pair<int,int>> samples;
   int total=0;
   while(in>>ws&&!in.eof()){
     int j,w;
     if(!(in>>j>>w)||j<0||j>=2048||w<=0||w>10000||total+w>10000)return 3;
     total+=w;
     samples.emplace_back(j | ((1<<n)-2048),w);
   }
   if(in.fail()&&!in.eof())return 4;
   if(!total)return 5;
   vector<int> edges;
   U z=m;
   for(int v=1;v<11;v++)for(int u=0;u<v;u++,z>>=1)if(z&1){
     int edge=(1<<u)+(1<<v);
     for(auto [j,w]:samples)if((edge&j)==edge)return 6;
     edges.push_back(edge);
   }
   for(int s=0;s<2048;s++){
     int internal=14+n;
     for(int e:edges)if((e&s)&&(e&~s))internal--;
     int sum=internal*total;
     for(auto [j,w]:samples){
       int a=__builtin_popcount(j&s), b=__builtin_popcount(j)-a;
       sum+=(21-n)*w*min(a,b+1);
     }
     if(sum<18*total){cerr<<n<<" "<<m<<" "<<s<<endl;return 7;}
   }
   checked++;
 }
 cout<<checked<<endl;
}
