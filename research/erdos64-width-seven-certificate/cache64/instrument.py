from pathlib import Path
import hashlib,sys
s=Path('../seven/wide.cpp').read_bytes()
assert hashlib.sha256(s).hexdigest()=='983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472'
s=s.decode()
def change(a,b):
 global s
 assert s.count(a)==1,a
 s=s.replace(a,b)
change('struct Search {',r'''
#include <atomic>
std::atomic<unsigned long long> audit[4]{};
struct Search {
    // Check only actual eliminations, with no memoization or endpoint swaps.
    bool witness(int a,int b,Bits blocked,int depth,int off) const {
        if(a==b){
            int n=depth+off;
            return n==4||n==8||n==16||n==32;
        }
        if(depth+off>=32)return false;
        blocked|=at(a);
        for(Bits m=g.edge[a]&~blocked;m;m&=m-1)
            if(witness(first(m),b,blocked,depth+1,off))return true;
        return false;
    }
    void check(int a,int b,int pivot,int type)const {
        if(a==b||a==pivot||b==pivot||!witness(a,b,pivot<0?0:at(pivot),0,pivot<0?1:2)){
            std::cerr<<"unjustified rejection "<<a<<" "<<b<<" "<<pivot<<" "<<type<<std::endl;
            std::exit(6);
        }
        audit[type].fetch_add(1,std::memory_order_relaxed);
    }
''')
change('if(v!=g.n && possible) possible&=~shortOdd(v);','''if(v!=g.n && possible){
           Bits hit=shortOdd(v);
           for(Bits r=possible&hit;r;r&=r-1) check(v,first(r),-1,0);
           possible&=~hit;
        }''')
change('if(pairs[i]&rest) ok=false;', 'if(pairs[i]&rest){check(i,first(pairs[i]&rest),v,1);ok=false;}')
change('if(longOdd(v,first(t))){ok=false;', 'if(longOdd(v,first(t))){check(v,first(t),-1,2);ok=false;')
change('pairs[i]|=at(j);','check(i,j,v,3); pairs[i]|=at(j);')
change('std::cout<<"exhausted"', 'for(auto &x:audit)std::cerr<<x.load()<<" ";std::cerr<<std::endl;std::cout<<"exhausted"')
change('num_threads(2)','num_threads(4)')
if len(sys.argv)>1: change('Bits hit=shortOdd(v);','Bits hit=shortOdd(v)|possible;')
print(s)
