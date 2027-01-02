#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <cstdlib>
using namespace std;
using M=__uint128_t;
M bit(int i){return M(1)<<i;}
int first(M m){return (uint64_t)m?__builtin_ctzll((uint64_t)m):64+__builtin_ctzll((uint64_t)(m>>64));}
void need(bool ok,const char* msg){if(!ok){cerr<<msg<<endl;exit(4);}}
int readByte(ifstream& f){int b=f.get();need(b>=0,"truncated input");return b;}
struct Parent{
 M edge[74]{},ban[74]{},front=0;
 int n=0;
 bool path(int x,int y,int depth,int stop,M seen)const{
   if(x==y)return depth==3||depth==7||depth==15||depth==31;
   if(depth==stop)return false;
   for(M m=edge[x]&~seen;m;m&=m-1)
      if(path(first(m),y,depth+1,stop,seen|bit(x)))return true;
   return false;
 }
 int degree(int x)const{return __builtin_popcountll(edge[x])+__builtin_popcountll(edge[x]>>64);}
};
int main(int argc,char**){
 long long total=0,forced=0,eligible=0,matched=0,blocked=0;
 for(int step=0;step<60;step++){
  ifstream f("link64/certificate/L"+to_string(step),ios::binary),g("raw64/commands/M"+to_string(step),ios::binary);
  int w,i,k;
  need((f>>w>>i>>k)&&w==7&&i==step&&k>0&&f.get()==10,"header");
  for(int p=0;p<k;p++){
   Parent s;int len=readByte(f)*256;len+=readByte(f);
   while(len--){
    int t=readByte(f);
    if(t<2){need(s.n<74,"bound");if(t)s.front|=bit(s.n);s.n++;}
    else{
     int v=s.n-1,u=t>=130?t-130:t-4;
     need(u>=0&&u<v,"row");
     auto a=t>=130?s.ban:s.edge;
     a[v]|=bit(u);a[u]|=bit(v);
    }
   }
   total++;
   int v=-1;
   for(int x=0;x<s.n;x++)if((s.front&bit(x))&&s.degree(x)>=2){v=x;break;}
   int c=readByte(g);
   if(v==-1){g.ignore(4*c);continue;}
   forced++;
   int missing=3-s.degree(v);
   need(missing==0||missing==1,"degree");
   bool used[128]{};
   for(int j=0;j<c;j++){
    int x=readByte(g),sub=readByte(g),skip=readByte(g),fresh=readByte(g);
    need(x==v&&skip==0&&sub<128&&!used[sub]&&fresh+__builtin_popcount(sub)==missing,"wrong forced descriptor");
    used[sub]=true;
   }
   if(argc>1)used[0]=false;
   need(used[0],"missing empty forced subset");
   used[0]=false;matched++;
   if(missing){
    int rank=0;
    for(M m=s.front;m;m&=m-1,rank++){
     int y=first(m);need(rank<7,"width");
     if(v==y||s.degree(y)==3||(s.ban[v]&bit(y)))continue;
     eligible++;
     if(used[1<<rank]){used[1<<rank]=false;matched++;}
     else{
      need(s.path(v,y,0,15,0)||s.path(v,y,0,31,0),"unjustified forced omission");
      blocked++;
     }
    }
   }
   for(bool x:used)need(!x,"unexpected target");
  }
  need(f.get()==EOF&&g.get()==EOF,"trailing bytes");
  cout<<step<<" "<<total<<" "<<forced<<" "<<eligible<<" "<<matched<<" "<<blocked<<endl;
 }
}
