// Independent verifier. Reconstruct edges and enumerate maximal sets by
// pivoted clique recursion in the complement. No use of solver state.
#include <cstdint>
#include <stdexcept>
struct Audit {
  int n, full, a; int nei[14]={}; vector<pair<int,int>> edges;
  struct Entry {int s,loss; long long w;};
  vector<Entry> C;
  long long leaves=0;
  void verify(int j){
    ++leaves;
    __int128 margin=0;
    for(auto c:C){
      int left=__builtin_popcount(unsigned(c.s&j));
      int right=__builtin_popcount(unsigned(j&~c.s));
      margin+=(__int128)c.w*(18-c.loss-a*min(left,1+right));
    }
    if(margin<=0)throw runtime_error("nonpositive margin");
  }
  void extend(int j,int p,int x){
    if(!(p|x)){verify(j);return;}
    int u=__builtin_ctz(unsigned(p|x)),take=p&nei[u];
    while(take){
      int bit=take&-take;
      int v=__builtin_ctz(unsigned(bit));
      p^=bit; take^=bit;
      extend(j|bit,p&~nei[v],x&~nei[v]);x|=bit;
    }
  }
  Audit(const string& g,const vector<Term>& cert) {
    n=g.at(0)-63;a=21-n;
    if((n!=13 && n!=14)||g.size()!=1+(n*(n-1)/2+5)/6)throw runtime_error("format");
    full=(1<<n)-1;
    for(int i=0;i<n;i++){
      for(int j=0;j<i;j++){
        int k=i*(i-1)/2+j;
        if((g.at(1+k/6)-63)&(32>>(k%6))){
          edges.emplace_back(i,j);nei[i]|=1<<j;nei[j]|=1<<i;
        }
      }
    }
    if(edges.size()<(n==13?28:29)||edges.size()>42)throw runtime_error("range");
    for(auto [i,j]:edges)if(nei[i]&nei[j])throw runtime_error("triangle");
    for(int i=0;i<n;i++){
      if(__builtin_popcount(unsigned(nei[i]))>=a)throw runtime_error("degree");
      nei[i]|=1<<i;
    }
    for(const auto& term:cert){
      int s=stoi(term.first);
      if(s<0||s>full||term.second<=0||term.second>10000000000LL)throw runtime_error("term");
      int loss=0;
      for(auto [i,j]:edges)loss+=(((s>>i)^(s>>j))&1)==0;
      C.push_back({s,loss,term.second});
    }
    extend(0,full,0);
    if(!leaves)throw runtime_error("empty");
  }
};
