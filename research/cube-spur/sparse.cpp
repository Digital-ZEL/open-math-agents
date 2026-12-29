// Verify the finite premises of Growth.sparseSquare. For each exceptional
// prefix, check its five children. A failed search only flags the length
// for further work. It never implies impossibility.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;

struct Seed { int slope, lo, hi, first, parity; };
using i64=int64_t;
struct Bounds {
    int lo=101,hi=-101;
    int first[2][201] = {};
};
Bounds slope[7];

void require(bool ok){ if(!ok)throw runtime_error("invalid certificate data"); }

// Test a proposed last-piece multiplier. Work with the last sum plus one,
// after removing the odd dilation. Solve for the row count within each band.
bool piece(int n,int t,int w,const vector<uint8_t>& good){
    i64 end=12LL*n+t;
    if(w>n || w<=0 || !(w&1) || (end+w/2)%w) return false;
    i64 limit=(end+w/2)/w;
    for(int c:{6,4,2,3,5,1,0}){
        auto& b=slope[c];
        if(b.lo>b.hi)continue;
        i64 numerator=2*(limit-b.hi)-1;
        int scale=24+c;
        int first=max<i64>(1,(numerator+scale-1)/scale);
        int last=min<i64>(n/w,2*(limit-b.lo)/scale);
        for(int r=first;r<=last;r++){
            int u=n-w*r;
            if(u!=0 && (u>=int(good.size()) || !good[u]))continue;
            i64 a=limit-12LL*r;
            i64 shift=a-(i64(c)*r+1)/2;
            if(a<1 || a>3LL*r || shift<b.lo || shift>b.hi)continue;
            int firstAllowed=b.first[r%2][shift+100];
            if(!firstAllowed || r<firstAllowed)continue;
            require(t+12LL*u==a*w-w/2);
            return true;
        }
    }
    return false;
}

// The permitted inputs give z < 49 billion. Precompute the small
// primes once to enumerate possible odd dilation widths.
vector<int> primes;
void setup(){
    const int bound=225000;
    vector<bool> seen(bound);
    for(int d=3;d<bound;d+=2)if(!seen[d]){
        primes.push_back(d);
        for(int x=d+d;x<bound;x+=d)seen[x]=true;
    }
}

bool other(int n,int t,const vector<uint8_t>& good){
    if(piece(n,t,1,good))return true;
    i64 z=24LL*n+2*t-1;
    vector<int> widths{1};
    auto extend=[&](i64 factor,int power){
        size_t count=widths.size();
        for(size_t j=0;j<count;++j){
            i64 w=widths[j];
            for(int i=0;i<power;++i){
                if(factor>n/w)break;
                w*=factor;
                if(piece(n,t,int(w),good))return true;
                widths.push_back(int(w));
            }
        }
        return false;
    };
    for(i64 d:primes){
        if(d*d>z)break;
        if(z%d)continue;
        int power=0;
        do{z/=d;++power;}while(z%d==0);
        if(extend(d,power))return true;
    }
    return z>1 && extend(z,1);
}

void certify(int t,int A,int K){
    require(7<=t && t<=100000 && A>=4 && A<=400000000 && 2<=K && K<=50000);
    int m=(t+2)/3;
    require(m<=A);
    int stop=5*A+m;
    int64_t inspected=0;
    vector<uint8_t> good(A,1);
    vector<int> gaps;
    // Zero denotes an empty prefix, never a growth seed. The first
    // lengths 1,...,m-1 are too short. Work through the gaps in order.
    for(int x=0;x<m;x++){gaps.push_back(x);good[x]=0;}
    // List order is increasing. Every untested n >= m has a strictly
    // shorter, unflagged parent p=(n-m)/5 >= 4. When a child is inspected
    // its smaller prefixes have already been classified, by the growth
    // rule or by a successful explicit join.
    for(size_t j=0;j<gaps.size();++j){
        int p=gaps[j];
        for(int n=5*p+m;n<5*p+m+5;n++){
            inspected++;
            if(other(n,t,good)){
                // A short cover is usable as a prefix but not for Growth.five.
                if(n<4)gaps.push_back(n);
                continue;
            }
            require(n<A);
            gaps.push_back(n);
            good[n]=0;
        }
    }
    int last_square=0;
    for(int k=1;int64_t(k)*k<A;k++)if(!good[k*k])last_square=k;
    require(max(4,gaps.back()+1)==A);
    require(last_square<K);
    cout<<t<<" "<<A<<" "<<last_square+1<<" "<<stop-A<<" "<<inspected<<"\n"<<flush;
}

int main(){
    setup();
    int count;
    require(bool(cin>>count) && count>=1 && count<=1000);
    while(count--){
        Seed b;
        require(bool(cin>>b.slope>>b.lo>>b.hi>>b.first>>b.parity));
        require(b.slope>=0 && b.slope<=6 && b.first>=1 && b.first<=1000 &&
                b.lo>=-100 && b.lo<=b.hi && b.hi<=100 && b.parity>=-1 && b.parity<=1);
        auto& row=slope[b.slope];
        row.lo=min(row.lo,b.lo);
        row.hi=max(row.hi,b.hi);
        for(int parity=0;parity<=1;parity++)if(b.parity<0 || b.parity==parity){
            for(int j=b.lo;j<=b.hi;j++){
                int& k=row.first[parity][j+100];
                if(k==0 || b.first<k)k=b.first;
            }
        }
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
