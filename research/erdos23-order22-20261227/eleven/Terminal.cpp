#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
using namespace std;
using Mask=__uint128_t;
void emit(ostream& out,Mask x){if(x>=10)emit(out,x/10);out<<char(48+x%10);}
struct Graph {
  array<unsigned,13> adj{}, word{};
  int order[13]{};
  Graph(Mask m) {
    for(int i=0;i<13;i++) for(int j=0;j<i;j++){
      int e=(m>>(i*(i-1)/2+j))&1;
      word[i]=2*word[i]+e;
      if(e){adj[i]|=1u<<j;adj[j]|=1u<<i;}
    }
  }
  bool improves(int i=0,unsigned rest=8191){
    for(unsigned bits=rest;bits;bits&=bits-1){
      int x=__builtin_ctz(bits);
      unsigned w=0;
      for(int j=0;j<i;j++) w=w*2+((adj[x]>>order[j])&1);
      if(w>word[i])return true;
      if(w<word[i])continue;
      order[i]=x;
      if(improves(i+1,rest^(1u<<x)))return true;
    }
    return false;
  }
  void grow(unsigned rem, unsigned row, int edges, int cap) {
    if(edges>=18 && edges<=27 && __builtin_popcount(row)<=cap) {
      adj[12]=row;
      word[12]=0;
      for(int j=0;j<12;j++){
        word[12]=(word[12]<<1)+((row>>j)&1);
        adj[j]=(adj[j]&4095)|(((row>>j)&1)<<12);
      }
      if(!improves()){
        char g6[15]; g6[0]=76;g6[14]='\n';
        int code=0,pos=0;
        for(int i=1;i<13;i++)for(int j=0;j<i;j++){
          code=2*code+((adj[i]>>j)&1);
          if(++pos%6==0){g6[pos/6]=63+code;code=0;}
        }
        cout.write(g6,15);
      }
    }
    if(edges>=27 || __builtin_popcount(row)>=cap)return;
    while(rem){
      int i=__builtin_ctz(rem);
      rem&=rem-1;
      grow(rem&~adj[i],row|(1u<<i),edges+1,cap);
    }
  }
};
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 string line;
 while(cin>>line){
  Mask m=0;
  for(char c:line){if(c<'0'||c>'9')return 2;m=10*m+c-'0';}
  if(m>>66)return 3;
  Graph g(m);
  int cap=__builtin_popcount(g.adj[0]),vol=0;
  if(cap>7)return 4;
  unsigned eligible=0;
  for(int j=0;j<12;j++){
    int d=__builtin_popcount(g.adj[j]);
    vol+=d;
    if(d>cap)return 5;
    if(d==cap)continue;
    bool open=true;
    for(int i=j+1;i<12;i++)if(!(g.adj[i]&((1u<<(j+1))-1)))open=false;
    if(open)eligible|=1u<<j;
  }
  g.grow(eligible,0,vol/2,cap);
 }
 return cout.good()?0:1;
}
