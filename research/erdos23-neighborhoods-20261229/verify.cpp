// Independent integer checker. Input is a sequence of prefix games with dual witnesses.
#include <iostream>
#include <string>
#include <sstream>
#include <vector>
#include <algorithm>
using namespace std;
int main(){
 string line;
 while(getline(cin,line)){
  istringstream in(line);
  int n;unsigned long long mask;
  if(!(in>>n>>mask)||(n!=13&&n!=14)||mask>>55)return 1;
  vector<int> E;
  int idx=0;
  for(int j=0;j<11;j++)for(int i=0;i<j;i++,idx++)if((mask>>idx)&1)E.push_back((1<<i)|(1<<j));
  int L=n==13?1:2;
  vector<pair<int,int>> samples;
  int total=0,occ[11]={};
  while(in>>ws&&!in.eof()){
   int J,w,A[3];
   if(!(in>>J>>w>>A[0]>>A[1]>>A[2])||w<1||w>10000||total+w>10000)return 2;
   for(int S:{J,A[0],A[1],A[2]}){
    if(S<0||S>=2048)return 3;
    for(int e:E)if((S&e)==e)return 4;
   }
   if(n==13&&A[2]!=0)return 5;
   int added=0;
   for(int S:A)for(int i=0;i<11;i++)if((S>>i)&1){added++;occ[i]+=w;}
   if(int(E.size())+L+added>14+n)return 6;
   samples.emplace_back(J|((1<<n)-2048),w);
   total+=w;
  }
  if(!total)return 7;
  for(int S=0;S<2048;S++){
   int internal=L;
   for(int e:E)if((e&S)==0||(e&S)==e)internal++;
   int value=total*internal;
   for(int i=0;i<11;i++)if(!((S>>i)&1))value+=occ[i];
   for(auto [J,w]:samples){
    int p=min(__builtin_popcount(J&S),1+__builtin_popcount(J&~S));
    value+=w*(21-n)*p;
   }
   if(value<18*total){cerr<<mask<<" "<<S<<endl;return 8;}
  }
  cout<<mask<<'\n';
 }
}
