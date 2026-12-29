// Independent two-endpoint test for stabilization of the oriented excess.
// All arithmetic is integral. Every pair tried lies in [0,255] for m at most eight.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
using namespace std;
struct Audit {
    int m, k, d[8]{}, low[8]{};
    bool used[256]{};
    uint64_t rows=0, direct=0, extended=0, nodes=0, digest=0;
    array<uint64_t,80> histogram{};
    explicit Audit(int sz):m(sz) {}

    // Adjoin the cheapest currently unused labels to reach k originals.
    int completion(int sum,int i) const {
        for(int x=0, left=k-i; left; x++) {
            if(!used[x]) {sum+=x; --left;}
        }
        return sum-k*(k-1)/2;
    }
    // An original at x >= k costs at least 2*x-2*k+1 half-units.
    // A mate below k contributes the cost of one of the missing originals.
    bool search(int i,int budget,int half_left,int sum) {
        ++nodes;
        if(i==m) return completion(sum,i)<=budget;
        int l=d[i], first=max(0,k-l-(half_left+1)/2), last=k-1+(half_left+1)/2;
        if(i && l==d[i-1]) last=min(last,low[i-1]-1);
        for(int x=last; x>=first; --x) {
            int y=x+l;
            if(used[x]||used[y]) continue;
            int cost=max(0,2*x-2*k+1)+max(0,2*k-1-2*y);
            if(cost>half_left) continue;
            low[i]=x;
            used[x]=used[y]=true;
            bool ok=search(i+1,budget,half_left-cost,sum+x);
            used[x]=used[y]=false;
            if(ok) return true;
        }
        return false;
    }
    // Confirm the small-side witness independently of the recursion.
    void witness(int value) const {
        array<bool,256> occupied{};
        int sum=0;
        for(int i=0;i<m;++i) {
            int x=low[i], y=x+d[i];
            if(x<0||y>=256||occupied[x]||occupied[y]) throw logic_error("overlap");
            occupied[x]=occupied[y]=true;
            sum+=x;
        }
        if(sum!=m*(m-1)/2+value) throw logic_error("sum");
    }
    void test() {
        int bound=0,total=0,g=0;
        for(int r=1;r<=m;++r) {
            total+=d[r-1];
            g=gcd(g,d[r-1]);
            int s=r%g;
            bound=max(bound,(r*r+s*(g-s)-total+1)/2);
        }
        k=m;
        int value=bound;
        while(!search(0,value,2*value,0)) {
            if(++value>m*(m-1)/2) throw logic_error("greedy bound");
        }
        witness(value);
        if(value==bound) ++direct;
        else {
            k=5*m-4;
            if(search(0,value-1,2*(value-1),0)) {
                cout<<"counterexample "<<m<<" charge "<<value<<" lengths";
                for(int i=0;i<m;++i) cout<<" "<<d[i];
                cout<<" lows";
                for(int i=0;i<m;++i) cout<<" "<<low[i];
                cout<<endl;
                throw logic_error("stabilization failed");
            }
            ++extended;
        }
        ++rows;
        ++histogram[value];
        digest=digest*1000003+value+1;
    }
    void all(int i) {
        if(i==m) {test(); return;}
        int l=i?d[i-1]:1;
        int stop=i?l+m+3*i-3:m;
        for(int x=l;x<stop;++x) {
            d[i]=x;
            all(i+1);
        }
    }
    void run() {
        all(0);
        uint64_t want=m-1;
        for(int i=1;i<m;++i) want*=m+3*i-3;
        if(rows!=want||direct+extended!=rows) throw logic_error("coverage");
        cout<<m<<" "<<rows<<" "<<direct<<" "<<extended<<" "<<nodes<<" "<<digest<<" histogram";
        for(int i=0;i<=m*(m-1)/2;++i) cout<<" "<<histogram[i];
        cout<<endl;
    }
};
int main(int argc,char**argv) {
    int maxm=argc==2?stoi(argv[1]):8;
    if(maxm<2||maxm>8||argc>2) return 2;
    for(int m=2;m<=maxm;++m) Audit(m).run();
}
