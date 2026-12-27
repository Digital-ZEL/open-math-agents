// Third finite check, restricted to the remaining R2.H2 domain.
// Iterate the ORIGINAL map, recording the first H2 witness, not the first smaller value.
#include <cstdint>
#include <cstdlib>
#include <algorithm>
#include <cmath>
#include <iostream>
#include <string>
using U=uint64_t;
using W=__uint128_t;
static U root(U x){
 U a=std::sqrt(static_cast<double>(x));
 if (a>=(U(1)<<31))std::abort();
 if (a*a>x) --a;
 else if ((a+1)*(a+1)<=x) ++a;
 if(a*a>x || (a+1)*(a+1)<=x)std::abort();
 return a;
}
static W wide(W x){
 if(x>=(W(1)<<126))std::abort();
 if(!(x&1))return x/2;
 W r=0;
 for(W step=W(1)<<62;step;step>>=1){
  W k=r|step;
  if(k*k<=x)r=k;
 }
 ++r;
 if((r-1)*(r-1)>x || r*r<=x)std::abort();
 return x+r*r;
}
int main(int argc,char **argv){
 if(argc!=3)return 1;
 U lo=std::stoull(argv[1]),hi=std::stoull(argv[2]);
 if(!lo||lo>hi||hi>1000000000000ULL)return 2;
 U down=0,up=0,steps=0,longest=0,seed=0,esc=0;
 for(U q=std::max<U>(5,root(lo)|1);q*q<=hi;q+=2){
  const U B=(q+1)*(q+1),low=q*q,high=(q+2)*(q+2);
  U l=std::max(low,lo),h=std::min(hi,B-1);
  for(U r=root(l+B)|1;r*r<=h+B;r+=2){
   U a=std::max(l+B,r*r)-B, b=std::min(h+B,(r+1)*(r+1)-1)-B;
   // For odd x only m odd with x=m+t² and t even can be a predecessor.
   // t is the least integer with 2t²>x. Within each t range the
   // predecessor filter deletes a suffix.
   while(a<=b){
    U t=root(a/2)+1;
    U last=std::min(b,2*t*t-1);
    U keep=(t&1)?last:std::min(last,2*t*t-2*t);
    for(U n=a|1; n<=keep;n+=2){
     U x=n+B,i=1;
     for(;;){
      if(i>=1000000 || x==0) return 3;
      if(x<low){down++;break;}
      if(x>n && x<high){up++;break;}
      if(x>=(U(1)<<62)){
       W v=x;
       while(v>=(W(1)<<62)){
        if(++i>=1000000) return 4;
        v=wide(v);
       }
       x=U(v);
      }else{
       if(x&1){U s=root(x)+1;x+=s*s;}
       else x>>=1;
       ++i;
      }
     }
     steps+=i;
     if(i>longest){longest=i;seed=n;esc=x;}
    }
    a=last+1;
   }
  }
 }
 std::cout<<lo<<','<<hi<<','<<down<<','<<up<<','<<steps<<','<<longest<<','<<seed<<','<<esc<<'\n';
}
