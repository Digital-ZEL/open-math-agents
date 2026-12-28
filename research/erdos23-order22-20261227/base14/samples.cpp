#include <algorithm>
#include <string>
#include <iostream>
#include <vector>
using namespace std;
using Term=pair<string,long long>;
#include "audit.hpp"
int main(){
  string g;cin>>g;int stage;cin>>stage;
  string s;long long w;vector<Term> cert;
  while(cin>>s>>w)cert.emplace_back(s.substr(1),w);
  Audit original(g,cert);
  cout<<original.leaves<<" maximal rows\n";
  for(auto c:vector<vector<Term>>{{{"0",1}},{{"16384",1}},{{"123",0}}, {}}){
    try {Audit bad(g,c);return 1;}catch(const runtime_error& e){cout<<e.what()<<" rejected\n";}
  }
}
