// OEIS A326823. Work through every odd nonterminal, visit every individual step.
// Arguments are inclusive lower and upper bounds. A nonzero exit invalidates the block.
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
using U = uint64_t;
int main(int argc,char**argv) {
  if (argc!=3) return 1;
  const U lo=std::stoull(argv[1]),hi=std::stoull(argv[2]);
  if (lo<1 || lo>hi || hi>=(U(1)<<61)) return 1;
  U starts=0,steps=0,sumStop=0,peak=0,peakAt=0,len=0,lenAt=0;
  for (U n=lo|1;n<=hi;n+=2) {
    if (n==1||n==11) continue;
    U x=n,i=0;
    do {
      if (++i>1000000 || x>=(U(1)<<62)) {std::cerr<<"bound "<<n<<' '<<x<<' '<<i<<'\n';return 2;}
      if ((x&1)==0) x/=2;
      else {
        const U b=static_cast<U>(std::sqrt(static_cast<double>(x)));
        if (b>(U(1)<<31)) return 3;
        U r=b+1;
        if (b*b>x) --r;
        if (r*r<=x) ++r;
        if (r<1 || r>(U(1)<<31) || (r-1)*(r-1)>x || r*r<=x) {
          std::cerr<<"bad square "<<n<<' '<<x<<' '<<r<<'\n';return 4;
        }
        x+=r*r;
      }
      if (x>peak) {peak=x;peakAt=n;}
    } while (x>=n && x!=11);
    if (x==0 || !(x<n || x==11)) return 5;
    if (i>len) {len=i;lenAt=n;}
    ++starts;steps+=i;sumStop+=x; // only the diagnostic sum may wrap, modulo 2^64
  }
  if (starts!=((hi+1)/2-lo/2-(lo<=1&&hi>=1)-(lo<=11&&hi>=11))) return 6;
  std::cout<<lo<<','<<hi<<','<<starts<<','<<steps<<','<<sumStop<<','<<peak<<','<<peakAt<<','<<len<<','<<lenAt<<'\n';
}
