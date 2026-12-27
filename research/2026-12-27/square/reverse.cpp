// Independent check of A326823. Work from highest odd to lowest.
// Between consecutive odd values, collapse all divisions by two, stopping at the first drop.
// For each odd, find ceil(sqrt(x+1)) and verify the defining inequalities using 128-bit products.
#include <algorithm>
#include <cstdint>
#include <cmath>
#include <cstdlib>
#include <cstdio>
#include <cinttypes>
using V=uint64_t;
using Wide=__uint128_t;
static inline unsigned bits(V z){return 64-__builtin_clzll(z);}
static inline V jump(V x){
    if(x>=(V(1)<<62)) std::abort();
    const V t=x+1;
    V b=static_cast<V>(__builtin_sqrt(static_cast<double>(t)));
    if(!b||b>(V(1)<<31))std::abort();
    while(Wide(b)*b<t)b++;
    while(Wide(b-1)*(b-1)>=t)b--;
    const Wide y=Wide(x)+Wide(b)*b;
    if(y<=2*Wide(x) || y>=(Wide(1)<<63))std::abort();
    return V(y);
}
int main(int argc,char**argv){
    if(argc!=3)return 1;
    V low=std::strtoull(argv[1],nullptr,10),high=std::strtoull(argv[2],nullptr,10);
    if(!low||high<low||high>=(V(1)<<61))return 2;
    V howMany=0,total=0,endSum=0,top=0,topAt=0,maxLen=0,maxLenAt=0;
    for(V seed=high-!(high%2);seed>=low;){
        if(seed!=11 && seed!=1){
            V x=seed,length=0,highPoint=0;
            const auto l=bits(seed);
            while(x>=seed && x!=11){
                if(!(x&1)||length>=1000000)return 3;
                V y=jump(x);
                highPoint=std::max(y,highPoint);
                unsigned t=__builtin_ctzll(y);
                if((y>>t)<seed){
                    unsigned distance=bits(y)-l;
                    t=distance+((y>>distance)>=seed);
                }
                length+=1+t;
                x=y>>t;
            }
            if(!x)return 4;
            if(length>=maxLen){maxLen=length;maxLenAt=seed;}
            if(highPoint>=top){top=highPoint;topAt=seed;}
            howMany++;total+=length;endSum+=x;
        }
        if(seed<=2) break;
        seed-=2;
    }
    std::printf("%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",%" PRIu64 "\n",
        low,high,howMany,total,endSum,top,topAt,maxLen,maxLenAt);
}
