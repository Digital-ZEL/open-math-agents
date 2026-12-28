// Direct independent-neighborhood extensions of the saved depth-eleven lists.
// A permutation that increases the lower triangle rejects the new labeling.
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
  array<unsigned,12> adj{}, word{};
  int order[12]{};
  Graph(Mask m) {
    for(int i=0;i<12;i++) for(int j=0;j<i;j++){
      int e=(m>>(i*(i-1)/2+j))&1;
      word[i]=2*word[i]+e;
      if(e){adj[i]|=1u<<j;adj[j]|=1u<<i;}
    }
  }
  bool improves(int i=0,unsigned rest=4095){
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
  bool possible(int n) const {
    int t=n-12, cap=20-n,edges=0;
    bool blank=false;
    for(int i=0;i<12;i++){
      if(!word[i]){
        if(blank && edges<18)return false;
        if(edges+(n-i)*(n-i)/4<18)return false;
      }
      blank=!word[i];
      edges+=__builtin_popcount(word[i]);
      if(i && !(adj[i]&1))cap=min(cap,i-1);
    }
    if(edges>n+14 || edges+t*cap<18 || n*cap<36)return false;
    int u=0,w=0;
    for(int j=0;j<12;j++){
      int free=cap-__builtin_popcount(adj[j]);
      if(free<0)return false;
      for(int i=j+1;i<12;i++)
        if(!(adj[i]&((1u<<(j+1))-1)))free=0;
      u+=min(t,free);
      w+=min(t-1,free);
    }
    return 2*edges+u+t*cap>=36 && edges+max(u,w+t*t/4)>=18;
  }
};
int main(){
 for(int n:{13,14}){
  ifstream input("../ten/eleven"+to_string(n)+".txt");
  ofstream result("direct"+to_string(n)+".actual");
  if(!input || !result)throw runtime_error("missing files");
  uint64_t m;
  while(input>>m){
    Graph g(m);
    for(unsigned s=0;s<2048;s++){
      if(__builtin_popcount(s)>20-n)continue;
      bool ok=true;
      for(unsigned x=s;x;x&=x-1)if(g.adj[__builtin_ctz(x)]&s){ok=false;break;}
      if(!ok)continue;
      Mask child=m+(Mask(s)<<55);
      Graph h(child);
      if(h.possible(n)&&!h.improves()){emit(result,child);result<<'\n';}
    }
  }
 }
}
