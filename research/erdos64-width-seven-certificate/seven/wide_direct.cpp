#define UNIT
#include "wide.cpp"
#include <cassert>
#include <set>
#ifdef NDEBUG
#error assertions required
#endif

bool route(const State& h,int a,int b,int steps,Bits used) {
    if(steps==1) return (h.edge[a]&at(b))!=0;
    for(int t=0;t<h.n;++t)
        if((h.edge[a]&at(t))&&!(used&at(t))&&route(h,t,b,steps-1,used|at(t))) return true;
    return false;
}

bool violates(const State& h,int v){
    for(int a=0;a<h.n;++a) if(at(a)&h.edge[v])
        for(int b=0;b<a;++b) if(at(b)&h.edge[v])
            for(int k:{4,8,16,32})
                if(k<=h.n&&route(h,a,b,k-2,at(a)|at(b)|at(v))) return true;
    return false;
}

std::vector<Bits> labeled(const State& s){
    std::vector<Bits> k{s.front};
    for(int i=0;i<s.n;++i){
        bool live=s.front&at(i);
        assert(sizeOf(s.edge[i])>=1 && sizeOf(s.edge[i])<=3);
        assert(!live || !(s.edge[i]&s.front));
        assert(live || (sizeOf(s.edge[i])==3&&!s.ban[i]));
        assert(!(s.ban[i]&(at(i)|~s.front)));
        for(int j=0;j<s.n;++j) {
            assert(bool(s.edge[i]&at(j))==bool(s.edge[j]&at(i)));
            assert(bool(s.ban[i]&at(j))==bool(s.ban[j]&at(i)));
        }
        k.push_back(s.edge[i]);
        k.push_back(s.ban[i]);
    }
    return k;
}
using Set=std::set<std::vector<Bits>>;

Set reference(const State& s,int width){
    std::vector<int> live;
    int force=-1;
    for(int i=0;i<s.n;++i) if(s.front&at(i)){
        live.push_back(i);
        if(force<0&&sizeOf(s.edge[i])>=2) force=i;
    }
    Set answers;
    for(int v=0;v<=s.n;++v){
        if(v<s.n && !(s.front&at(v))) continue;
        if(force>=0&&v!=force) continue;
        for(unsigned subset=0;subset<at(live.size());++subset){
            State h=s;
            h.front&=~at(v);
            if(v==s.n) ++h.n;
            bool ok=true;
            h.ban[v]=0;
            for(int u:live) h.ban[u]&=~at(v);
            for(unsigned j=0;j<live.size();++j) if(at(j)&subset){
                int t=live[j];
                if(t==v||sizeOf(s.edge[t])==3||(s.ban[t]&at(v))) ok=false;
#ifndef PLAIN
                if(force<0&&v<s.n&&t<v) ok=false;
#endif
                h.edge[v]|=at(t);
                h.edge[t]|=at(v);
            }
            if(!ok||sizeOf(h.edge[v])>3) continue;
#ifndef PLAIN
            if(force<0) for(int a:live) for(int b:live) {
                if(a==v||b==v||a==b) continue;
                if(v==s.n||!subset||a<v||b<v) h.ban[a]|=at(b);
            }
#endif
            while(sizeOf(h.edge[v])<3) {
                int t=h.n++;
                h.front|=at(t);
                h.edge[v]|=at(t);
                h.edge[t]|=at(v);
            }
            if(sizeOf(h.front)<=width&&!violates(h,v)) answers.insert(labeled(h));
        }
    }
    return answers;
}

int main(){
    std::set<std::string> layer{""};
    uint64_t parents=0,children=0;
    for(int k=0;k<=8;++k){
        std::set<std::string> next;
        for(const auto& key:layer){
            State s(key);
            labeled(s);
            Set expected=reference(s,7),actual;
            Search(s,7).advance([&](const State& h){
                actual.insert(labeled(h));
                next.insert(h.pack());
            });
            assert(expected==actual);
            ++parents;
            children+=actual.size();
        }
        layer.swap(next);
    }
    std::cout<<"cubic parents "<<parents<<" children "<<children<<" direct check passed\n";
}
