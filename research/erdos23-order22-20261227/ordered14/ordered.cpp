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

bool ordered(const Graph& g,unsigned x){
    for(int i=1;i<12;i++){
        unsigned diff=(x^g.neighbors[i])&((1u<<i)-1);
        if(diff&&(x&(diff&-diff)))return false;
    }
    return true;
}
bool possible(const Graph& g,int cap,unsigned tight,bool joined){
    int need=18-g.edges-int(joined),bound=cap-int(joined);
    if(need<=0)return true;
    int a=min(bound,g.alpha(g.available));
    if(2*a<need)return false;
    vector<unsigned> rows;
    for(unsigned x=g.available;;x=(x-1)&g.available){
        int s=__builtin_popcount(x);
        if(s<=a&&s+a>=need&&ordered(g,x)&&g.alpha(x)==s){
            rows.push_back(x);
            for(unsigned y:rows)
                if(!(x&y&(joined?4095u:tight))&&s+__builtin_popcount(y)>=need)return true;
        }
        if(!x)break;
    }
    return false;
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 ifstream src(argv[1]),prior(argv[2]);
 if(!src||!prior)return 3;
 unordered_set<uint64_t> keep;
 string line;
 while(getline(prior,line))if(!keep.insert(parse(line,55)).second)throw runtime_error("duplicate");
 int total=0,rejected=0,used=0;
 Mask last=0;
 while(getline(src,line)){
    Mask m=parse(line,66);
    if(m<=last)throw runtime_error("order");
    last=m;
    if(!keep.count(m%((Mask)1<<55)))continue;
    total++;
    Graph g(m);
    int cap=__builtin_popcount(g.neighbors[0]);
    if(g.neighbors[0]!=(1u<<(cap+1))-2||cap<3||g.edges>28)throw runtime_error("input");
    if(g.edges>=18)continue;
    used++;
    unsigned tight=0;
    for(int i=0;i<12;i++)if(__builtin_popcount(g.neighbors[i])==cap-1)tight|=1u<<i;
    if(!possible(g,cap,tight,false)&&!possible(g,cap,tight,true)){emit(m);cout<<"\n";rejected++;}
 }
 cerr<<total<<" "<<used<<" "<<rejected<<"\n";
}
