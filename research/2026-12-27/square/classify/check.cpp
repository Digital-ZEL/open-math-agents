// Check Landing.lean's test by simulating the additions and halvings individually.
// No interval or residue counting. Enumerate all positive odd inputs.
#include <cstdint>
#include <iostream>
#include <string>
#include <cstdlib>
#include <cmath>
using U=uint64_t;
inline U root(U x){
 if(x>=(U(1)<<62))std::abort();
 U r=std::sqrt(double(x));
 if(r*r>x)--r;
 if((r+1)*(r+1)<=x)++r;
 if(r*r>x || (r+1)*(r+1)<=x)std::abort();
 return r;
}
inline U square(U t){return t*t;}
int main(int argc,char**argv){
 if(argc!=3)return 1;
 U lo=std::stoull(argv[1]),hi=std::stoull(argv[2]);
 if(!lo||lo>hi||hi>500000000000ULL)return 2;
 U counts[64][2]={};
 for(U x=(lo|1);x<=hi;x+=2){
  U q=root(x);
  if(q<5 || !(q&1))continue;
  U y=x+square(q+1),r=root(y);
  if(!(r&1))continue;
  U t=root(x/2)+1,m=x-square(t);
  if(m%2 && m>0 && m<x && m+square(root(m)+1)==x)continue;
  U v=y+square(r+1);
  int k=2;
  if(!(v%2))return 3;
  while(root(v)%2){
   v+=square(root(v)+1);
   if(++k>=63)return 4;
  }
  // At the end of each pair, the gap either stays positive and
  // halves again, or the value is even, ready for unpaired divisions.
  for(int i=0;v&1;i++){
   if(i>=64)return 5;
   v+=square(root(v)+1);
   if(v%2)return 6;
   v/=2;
  }
  int j=0;
  while(j<k && v%2==0){v/=2;j++;}
  if(j==k && !(x<v && v<square(q+2)))return 7;
  if(j!=k && !(v>2*x && v%2))return 8;
  counts[k][j!=k]++;
 }
 std::cout<<lo<<','<<hi;
 for(int i=2;i<64;i++)std::cout<<','<<counts[i][0]<<','<<counts[i][1];
 std::cout<<'\n';
}
