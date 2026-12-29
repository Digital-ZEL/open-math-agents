// Check the finite premises of Growth.cutoff. This checker never has to
// assume that a missing entry means no construction exists.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;

struct Seed { int slope, lo, hi, first, parity; };
using i64=int64_t;
vector<Seed> seeds;

void require(bool ok){ if(!ok)throw runtime_error("invalid certificate data"); }

// Test a proposed last-piece multiplier. Work with the last sum plus one,
// after removing the odd dilation. Solve for the row count within each band.
bool piece(int n,int t,int w,const vector<uint8_t>& good){
    i64 end=12LL*n+t;
    if(w>n || w<=0 || !(w&1) || (end+w/2)%w) return false;
    i64 limit=(end+w/2)/w;
    for(auto b:seeds){
        i64 numerator=2*(limit-b.hi)-1;
        int scale=24+b.slope;
        int first=max<i64>(b.first,numerator/scale);
        int last=min<i64>(n/w,2*(limit-b.lo)/scale);
        for(int r=first;r<=last;r++){
            if(b.parity!=-1 && r%2!=b.parity)continue;
            int u=n-w*r;
            if(u!=0 && !good[u])continue;
            i64 a=limit-12LL*r;
            i64 shift=a-(i64(b.slope)*r+1)/2;
            if(a<1 || shift<b.lo || shift>b.hi)continue;
            require(t+12LL*u==a*w-w/2);
            return true;
        }
    }
    return false;
}

bool other(int n,int t,const vector<uint8_t>& good){
    if(piece(n,t,1,good))return true;
    i64 z=24LL*n+2*t-1;
    for(i64 d=3;d*d<=z;d+=2){
        if(z%d)continue;
        if(piece(n,t,d,good) || (z/d<=n && piece(n,t,z/d,good)))return true;
    }
    return false;
}

void certify(int t,int A,int K){
    require(7<=t && t<=100000 && A>=4 && A<=40000000 && 2<=K && K<=50000);
    int m=(t+2)/3;
    int stop=5*A+m;
    vector<uint8_t> good(stop);
    int last_square=0;
    int k=1;
    for(int n=1;n<stop;n++){
        // Growth.five directly turns any established cover at p>=4 into
        // covers for the five consecutive lengths 5p+m through 5p+m+4.
        int p=n>=m?(n-m)/5:0;
        if(p>=4 && good[p])good[n]=1;
        else if(n>=m && other(n,t,good))good[n]=1;
        if(n>=A)require(good[n]);
        if(n==int64_t(k)*k){
            if(!good[n])last_square=k;
            k++;
        }
    }
    require(last_square<K);
    cout<<t<<" "<<A<<" "<<last_square+1<<" "<<stop-A<<"\n"<<flush;
}

int main(){
    int count;
    require(bool(cin>>count) && count>=1 && count<=1000);
    while(count--){
        Seed b;
        require(bool(cin>>b.slope>>b.lo>>b.hi>>b.first>>b.parity));
        require(b.slope>=0 && b.slope<=6 && b.first>=1 && b.first<=1000 &&
                b.lo>=-100 && b.lo<=b.hi && b.hi<=100 && b.parity>=-1 && b.parity<=1);
        seeds.push_back(b);
    }
    int rows;
    require(bool(cin>>rows) && rows>0);
    while(rows--){
        int t,A,K;
        require(bool(cin>>t>>A>>K));
        certify(t,A,K);
    }
    cin>>ws;
    require(cin.eof());
}
