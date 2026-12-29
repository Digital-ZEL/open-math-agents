// Independent aggregation by enumerating every permitted remaining length.
// g is odd, so r carries the entire two-part of k squared.
#include <cstdint>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>
#include <cassert>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
    if(argc!=2)return 2;
    int n=stoi(argv[1]);
    if(n<3 || n>10000000)return 2;
    vector<int> factor(n+1);
    for(int p=2;p<=n;p++)if(!factor[p])
        for(int a=p;a<=n;a+=p)factor[a]=p;
    U forbid[100]={};
    for(int p=3;p<100;p+=2)for(int j=0;j<50;j++)
        if((2*j+1)%p==0)forbid[p]|=U(1)<<j;
    U sum=0,record=0,at=0;
    vector<pair<U,U>> rows;
    for(int k=3;k<=n;k++){
        int a=k;
        U r0=1;
        while(a%2==0){r0*=4;a/=2;}
        rows.clear();rows.emplace_back(r0,0);
        while(a!=1){
            int p=factor[a];
            U mask=(p<100?forbid[p]:0),pw=1;
            size_t d=rows.size();
            do{
                a/=p;
                for(int b=0;b<2;b++){
                    pw*=p;
                    for(size_t j=0;j<d;j++)
                        rows.emplace_back(rows[j].first*pw,rows[j].second|mask);
                }
            }while(a%p==0);
        }
        U cnt=0;
        for(auto [r,bad]:rows){
            int upto=int(min<U>(50,r/2));
            cnt+=__builtin_popcountll(((U(1)<<upto)-1)&~bad);
            if(r>101 && r%101 && r!=102 && r!=103 && r!=105)cnt++;
            if(r>105 && gcd(r,U(105))==1 && r!=106 && r!=107 && r!=109)cnt++;
            if(r>107 && r%107 && r!=108 && r!=109 && r!=111)cnt++;
            if(r>103 && r%103 && r!=104 && r!=105 && r!=107)cnt++;
            for(U j:{1,2,4})if(r>99+j && ((r-j)&1)){
                assert(gcd(r,r-j)==1);
                cnt++;
            }
        }
        sum+=cnt;
        if(cnt>record){record=cnt;at=k;}
    }
    cout<<n<<" "<<sum<<" "<<record<<" "<<at<<"\n";
}
