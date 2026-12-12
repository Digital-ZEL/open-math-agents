#include <algorithm>
#include <array>
#include <cmath>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using UI=unsigned;
int n, mult, full;
unsigned char pc[8192];
const long long weights[600]={100000000000,87809543092,77105158580,67705687450,59452054797,52204577676,45840601131,40252422403,35345468196,31036694127,27253179303,23930892224,21013607120,18451952399,16202575093,14227407159,12493021220,10970064852,9632763823,8458485900,7427357821,6521928967,5726876027,5028743672,4415716842,3877420783,3404745473,2989691444,2625234397,2305206329,2024191145,1777432995,1560755792,1370492530,1203423228,1056720438,927901389,814785970,715459837,628242014,551656442,484407001,425355574,373502786,327971090,287989916,252882629,222055081,194985552,171215923,150343919,132016309,115922917,101791384,89382549,78486408,68918556,60517069,53139762,46661782,40973498,35978641,31592681,27741388,24359586,21390042,18782498,16492825,14482275,12716819,11166581,9805324,8610010,7560410,6638762,5829466,5118828,4494819,3946880,3465738,3043248,2672262,2346501,2060452,1809274,1588715,1395043,1224981,1075650,944524,829382,728276,639496,561539,493085,432975,380194,333846,293149,257413,226033,198478,174283,153037,134381,118000,103615,90984,79892,70153,61601,54092,47498,41707,36623,32159,28238,24796,21773,19119,16788,14742,12945,11367,9981,8764,7696,6758,5934,5211,4575,4018,3528,3098,2720,2389,2097,1842,1617,1420,1247,1095,961,844,741,651,572,502,441,387,340,298,262,230,202,177,156,137,120,105,93,81,71,63,55,48,42,37,33,29,25,22,19,17,15,13,12,10,9,8,7,6,5,5,4,4,3,3,2,2,2,2,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};
struct Game {
 int M=0, e=0;
 UI adj[13]={}, J[128]={};
 vector<short> cuts;
 unsigned char costs[8192][128];
 unsigned char done[8192]={};
 int X[128]={};
 long long W[128]={};
 void mis(UI U,UI P,UI D) {
  if (!P) {if(!D) J[M++]=U;return;}
  int z=__builtin_ctz(P|D);
  UI bs=P & (adj[z]|(1u<<z));
  while(bs){
   int i=__builtin_ctz(bs);UI b=1u<<i;bs-=b;P-=b;
   mis(U|b,P&~adj[i],D&~adj[i]);D|=b;
  }
 }
 int base(UI S){
  int cross=0;
  for(UI t=S;t;t&=t-1)cross+=pc[adj[__builtin_ctz(t)]&~S];
  return e-cross;
 }
 void add(int s){
  if(done[s])return;
  done[s]=1;
  int b=base(s);if (b>=18)return;
  for(int j=0;j<M;j++){
   int h=pc[J[j]&s];
   costs[s][j]=b+mult*min(h,1+pc[J[j]]-h);
  }
  cuts.push_back(s);
 }
 void both(int s){add(s);add(full^s);}
 void near(int s){for(int i=0;i<n;i++)both(s^(1<<i));}
 vector<short> play(const string& line,int limit){
  int pos=0;
  for(int j=1;j<n;j++)for(int i=0;i<j;i++,pos++)
   if((line[1+pos/6]-63)&(32>>(pos%6)))adj[i]|=1<<j,adj[j]|=1<<i,e++;
  mis(0,full,0);
  for(int j=0;j<M;j++)both(J[j]);
  for(int i=0;i<n;i++)both(adj[i]);
  vector<short> support;
  int high=0;
  for(int r=0;r<limit;r++){
   if(r==6){for(int j=0;j<M;j++)near(J[j]);}
   if(r==18){for(int i=0;i<n;i++)near(adj[i]);}
   if(r==28){for(int i=1;i<=full;i++)add(i);}
   if(cuts.empty()) {for(int i=1;i<=full;i++)add(i);if(cuts.empty())break;}
   for(int j=0;j<M;j++)W[j]=weights[min(599,high-X[j])];
   int best=-1;
   long long val=0x7fffffffffffffffLL;
   for(int s:cuts){
    long long v=0;
    for(int j=0;j<M;j++)v+=costs[s][j]*W[j];
    if(v<val)val=v,best=s;
   }
   if(best<0)break;
   support.push_back(best);
   high=0;
   for(int j=0;j<M;j++)high=max(high,X[j]+=costs[best][j]);
   if(high<18*(r+1))return support;
  }
  return {};
 }
};
int main(int argc,char **argv){
 if(argc!=4)return 1; n=stoi(argv[1]);mult=21-n;full=(1<<n)-1;
 int target=stoi(argv[2]), cap=stoi(argv[3]);
 for(int i=1;i<=full;i++)pc[i]=pc[i>>1]+(i&1);
 if(n!=12 && n!=13)return 1;
 vector<string> L;string line;
 while(getline(cin,line)){if(line.size()!=size_t(1+(n*(n-1)/2+5)/6) || line[0]!=63+n || line.find_first_not_of("?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~")!=string::npos)return 2;L.push_back(line);if(target>0 && (int)L.size()>=target)break;}
 int fail=0;long long total=0;
 double t=omp_get_wtime();
 for(int l=0;l<(int)L.size();l+=10000){
  int r=min(l+10000,(int)L.size());vector<vector<short>> C(r-l);
  #pragma omp parallel for schedule(dynamic,8)
  for(int i=l;i<r;i++){Game g;C[i-l]=g.play(L[i],cap);}
  for(int i=l;i<r;i++){
   if(C[i-l].empty())fail++;
   total+=C[i-l].size();
   cout<<L[i];for(auto s:C[i-l])cout<<" "<<s;cout<<"\n";
  }
  cout.flush();
  if(r%50000==0||r==(int)L.size())cerr<<r<<" missed="<<fail<<" avg="<<double(total)/r<<" seconds="<<omp_get_wtime()-t<<"\n";
 }
}
