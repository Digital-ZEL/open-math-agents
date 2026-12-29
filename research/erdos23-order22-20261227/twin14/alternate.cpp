// Recompute the order-14 depth-twelve intersection test from raw masks.
// Use maximum independent sets by include/exclude recurrence, then look
// for a full-sized second independent set outside each optimum.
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
    bool disjoint(unsigned pool,unsigned chosen,int need,int a)const{
        if(!need) return alpha(available & ~chosen)==a;
        if(__builtin_popcount(pool)<need) return false;
        int i=__builtin_ctz(pool);
        unsigned rest=pool&(pool-1);
        return disjoint(rest,chosen,need,a) ||
            disjoint(rest & ~neighbors[i],chosen|(1u<<i),need-1,a);
    }
};
int main(int argc,char**argv){
    if(argc!=3) return 2;
    ifstream src(argv[1]), prior(argv[2]);
    if(!src||!prior) return 3;
    unordered_set<uint64_t> keep;
    string line;
    while(getline(prior,line)) if(!keep.insert(parse(line,55)).second)
        throw runtime_error("duplicate parent");
    vector<Mask> hits;
    size_t retained=0,tight=0;
    while(getline(src,line)){
        Mask m=parse(line,66);
        if(!keep.count(m&((Mask(1)<<55)-1))) continue;
        retained++;
        Graph g(m);
        int a=g.alpha(g.available);
        if(g.edges+2*a+1<18) throw runtime_error("earlier bound");
        if(g.edges+2*a+1==18){
            tight++;
            if(!g.disjoint(g.available,0,a,a)) hits.push_back(m);
        }
    }
    if(!src.eof()||!prior.eof()) return 4;
    sort(hits.begin(),hits.end());
    cerr<<retained<<" "<<tight<<" "<<hits.size()<<"\n";
    for(Mask m:hits){ emit(m); cout<<'\n'; }
}
