#include <algorithm>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Term=pair<string,long long>;
#include "audit.hpp"
int main(){
  string g="L???C@w]Bo^?@~";
  Audit ok(g,{{"6144",14},{"4064",8}});
  for(vector<Term> c:vector<vector<Term>>{{{"0",1}},{{"6144",0}},{{"8192",1}}, {}}){
    try {Audit bad(g,c);return 1;}catch(const runtime_error& e){cout<<e.what()<<"\n";}
  }
}
