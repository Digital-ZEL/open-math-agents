// Order-14 crossing budgets by maximum independent set recurrence.
#include <array>
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=__uint128_t;

Mask parse(const string& s,int bits){
    if(s.empty() || (s.size()>1 && s[0]=='0')) throw runtime_error("format");
    Mask m=0;
    for(char ch:s){
        if(ch<'0'||ch>'9') throw runtime_error("digit");
        m=10*m+(ch-'0');
        if(m>>bits) throw runtime_error("overflow");
    }
    return m;
}
void emit(Mask x){
    if(x>=10) emit(x/10);
    cout<<char('0'+x%10);
}
struct Graph {
    array<unsigned,12> neighbors{};
    int edges=0;
    unsigned available=0;
    explicit Graph(Mask m){
        unsigned closed=0;
        for(int i=1;i<12;++i){
            unsigned row=m & ((1u<<i)-1);
            m>>=i;
            // Columns before the first 1 have already become frozen.
            closed |= row ? ((row & -row)-1) : ((1u<<i)-1);
            for(int j=0;j<i;j++) if((row>>j)&1){
                neighbors[i]|=1u<<j;
                neighbors[j]|=1u<<i;
                edges++;
            }
        }
        int cap=__builtin_popcount(neighbors[0]);
        if(cap>6) throw runtime_error("degree");
        for(int i=0;i<12;i++){
            int d=__builtin_popcount(neighbors[i]);
            if(d>cap) throw runtime_error("degree order");
            if(d<cap && !(closed>>i&1)) available|=1u<<i;
        }
    }
    int alpha(unsigned s)const{
        if(!s) return 0;
        int i=__builtin_ctz(s);
        unsigned rest=s&(s-1);
        return max(alpha(rest),1+alpha(rest & ~neighbors[i]));
    }
};
int main(int argc,char**argv){
    if(argc!=3)return 2;
    ifstream src(argv[1]),prior(argv[2]);
    if(!src||!prior)return 3;
    unordered_set<uint64_t> keep;
    string line;
    while(getline(prior,line))
        if(!keep.insert(parse(line,55)).second)throw runtime_error("duplicate");
    int total=0,improved=0;
    array<int,13> sizes{};
    while(getline(src,line)){
        Mask m=parse(line,66);
        if(!keep.count(m%((Mask)1<<55)))continue;
        ++total;
        Graph g(m);
        int d=__builtin_popcount(g.neighbors[0]);
        if(g.neighbors[0]&(1u<<(d+1)))throw runtime_error("bound");
        int baseline=2*g.alpha(g.available);
        pair<int,int> best={baseline,0};
        // Enumerate even the columns with spare degree >= 2.
        for(unsigned r=g.available;r;r=(r-1)&g.available){
            int cost=0;
            for(unsigned s=r;s;s&=s-1)
                cost+=d-__builtin_popcount(g.neighbors[__builtin_ctz(s)]);
            if(cost>=best.first)continue;
            best=min(best,make_pair(cost+2*g.alpha(g.available&~r),__builtin_popcount(r)));
        }
        if(best.first<baseline)++improved;
        ++sizes[best.second];
        int v=2*g.edges;
        if(v+best.first+2*d<36||v+2*best.first+2<36){emit(m);cout<<"\n";}
    }
    cerr<<total<<" "<<improved;
    for(int count:sizes)cerr<<" "<<count;
    cerr<<"\n";
}
