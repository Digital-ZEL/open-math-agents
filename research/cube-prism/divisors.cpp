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
    // Recover the reduced widths directly from the affine bands.
    int bands;
    cin>>bands;
    struct B{int c,b,r,p;};
    vector<B> seeds;
    for(int i=0;i<bands;i++){
        int c,b,h,r,p;cin>>c>>b>>h>>r>>p;
        for(int j=b;j<=h;j++)seeds.push_back({c,j,r,p});
    }
    int small[120]={};
    for(int r=1;r<120;r++){
        vector<bool> seen(6*r);
        for(auto [c,b,u,p]:seeds)if(r>=u && (p<0 || p==r%2)){
            int h=2*((c*r+1)/2+b)-1;
            if(h>=r && gcd(r,h)==1)seen[h]=true;
        }
        if(r==1)seen[5]=true;
        small[r]=count(seen.begin(),seen.end(),true);
    }
    using M=__uint128_t;
    M forbid[2][104]={},full[2]={};
    for(int p=0;p<2;p++){
        int ix=0;
        for(auto [c,b,u,e]:seeds)if(e<0||e==p){
            int j=2*b-1+(c*p)%2;
            if(c<1 || !j || (c==1&&j<0))continue;
            M bit=M(1)<<ix++;
            full[p]|=bit;
            for(int d=3;d<104;d+=2)if(j%d==0)forbid[p][d]|=bit;
        }
        assert(ix==92+p);
    }
    U sum=0,record=0,at=0;
    vector<pair<U,M>> rows;
    for(int k=3;k<=n;k++){
        int a=k;
        U r0=1;
        while(a%2==0){r0*=4;a/=2;}
        rows.clear();rows.emplace_back(r0,0);
        while(a!=1){
            int p=factor[a];
            M mask=(p<104?forbid[k%2][p]:0);U pw=1;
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
            if(r<120)cnt+=small[r];
            else{
                M ok=full[k%2]&~bad;
                cnt+=__builtin_popcountll(U(ok))+__builtin_popcountll(U(ok>>64));
            }
        }
        sum+=cnt;
        if(cnt>record){record=cnt;at=k;}
    }
    cout<<n<<" "<<sum<<" "<<record<<" "<<at<<"\n";
}
