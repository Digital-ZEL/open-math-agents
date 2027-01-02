// Cubic specialization with forbidden live pairs and an unseen-neighbour exchange.
// Build with g++ -std=c++20 -O3 -fopenmp cubic.cpp -o cubic
#include <algorithm>
#include <fstream>
#include <cstdio>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <mutex>
#include <string>
#include <unordered_set>
#include <vector>
#include <omp.h>

using Bits = __uint128_t;
constexpr int N = 126;
constexpr Bits at(int v){ return Bits{1}<<v; }
int first(Bits b){ return uint64_t(b)?std::countr_zero(uint64_t(b)):64+std::countr_zero(uint64_t(b>>64)); }
int sizeOf(Bits b){ return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64)); }

struct State {
    Bits edge[N]{}, ban[N]{}, front=0;
    int n=0;

    State()=default;
    explicit State(const std::string& code){
        for (unsigned char t:code) {
            if(t<4) {
                if (t) front|=at(n);
                ++n;
            } else if(t>=130){
                ban[t-130]|=at(n-1);
                ban[n-1]|=at(t-130);
            } else {
                edge[t-4]|=at(n-1);
                edge[n-1]|=at(t-4);
            }
        }
    }
    // The label ordering only improves reuse. The entire marked graph is stored.
    std::string pack() const {
        unsigned id[N], inv[N];
        uint64_t hue[N], buf[N];
        for (int i=0;i<n;++i) {
            id[i]=i;
            hue[i]=sizeOf(edge[i])*128+2*sizeOf(ban[i])+status(i);
        }
        for (int r=0;r<7;++r) {
            for(int i=0;i<n;++i) {
                uint64_t h=hue[i]*0x9e3779b97f4a7c15ULL;
                for(Bits m=edge[i];m;m&=m-1) {
                    uint64_t a=hue[first(m)];
                    h+=(a+13)*(a+5);
                }
                for(Bits m=ban[i];m;m&=m-1) h+=11*hue[first(m)];
                buf[i]=h;
            }
            std::copy_n(buf,n,hue);
        }
        std::sort(id,id+n,[&](int u,int v) {
            if(hue[u]!=hue[v]) return hue[u]<hue[v];
            return u<v;
        });
        for(int i=0;i<n;++i) inv[id[i]]=i;
        std::string code;
        code.reserve(n*3);
        for(int i=0;i<n;++i){
            int u=id[i];
            code.push_back(status(u));
            Bits prev=0;
            for(Bits m=edge[u];m;m&=m-1) prev|=at(inv[first(m)]);
            for(prev&=at(i)-1;prev;prev&=prev-1) code.push_back(4+first(prev));
            prev=0;
            for(Bits m=ban[u];m;m&=m-1) prev|=at(inv[first(m)]);
            for(prev&=at(i)-1;prev;prev&=prev-1) code.push_back(130+first(prev));
        }
        return code;
    }
    int status(int v) const {
        Bits t=at(v);
        return t&front?1:0;
    }

    // Split at a middle vertex. A left and right path can join exactly
    // when their other vertices are disjoint. Omit both original endpoints.
    struct Path {Bits mask;int prev;};
    void collect(int u,int rem,Bits available,Bits used,int *head,std::vector<Path>& nodes)const{
        if(rem==0){
            nodes.push_back({used&~at(u),head[u]});
            head[u]=int(nodes.size()-1);
            return;
        }
        for(Bits choices=edge[u]&available;choices;choices&=choices-1){
            int y=first(choices);
            collect(y,rem-1,available^at(y),used|at(y),head,nodes);
        }
    }
    bool join(int u,int rem,Bits available,Bits used,const int *head,const std::vector<Path>& nodes)const{
        if(!rem){
            for(int k=head[u];k>=0;k=nodes[k].prev)
                if((used&nodes[k].mask)==0)return true;
            return false;
        }
        for(Bits choices=edge[u]&available;choices;choices&=choices-1){
            int y=first(choices);
            if(join(y,rem-1,available^at(y),used|at(y),head,nodes))return true;
        }
        return false;
    }
    bool exact(int a,int b,int len,Bits pool)const{
        if(len==1)return edge[a]&at(b);
        if(sizeOf(pool)<len-1)return false;
        thread_local std::vector<Path> nodes;
        nodes.clear();
        int head[N];
        std::fill(head,head+N,-1);
        collect(a,len/2,pool,0,head,nodes);
        return !nodes.empty() && join(b,len-len/2,pool,0,head,nodes);
    }
};

struct Search {
    State g;
    int width;
    Bits full=0, internal=0;
    Bits oddShort[N]{}, oddLong[N]{};
    Bits knownShort=0, knownLong[N]{};

    explicit Search(State graph,int w):g(graph),width(w){

        for(int i=0;i<g.n;++i) {
            int d=sizeOf(g.edge[i]);
            if(d>3) std::abort();
            if(d==3) full|=at(i);
            if(d>=2) internal|=at(i);
        }

    }
    // List simple paths once per origin. Step counts 3,7,15 for a chord,
    // 2,6,14 for a vertex inserted between the ends.
    Bits shortReach(int x,Bits allowed,int depth,Bits want)const{
        Bits reached=0;
        for(Bits m=want;m;m&=m-1){
            int y=first(m);
            for(int length:{depth-12,depth-8,depth}){
                if(g.exact(x,y,length,allowed&~at(y))){reached|=at(y);break;}
            }
        }
        return reached;
    }
    Bits shortOdd(int v){
        if(!(knownShort&at(v))){
            Bits targets=g.front&~at(v);
            oddShort[v]=shortReach(v,(at(g.n)-1)^at(v),15,targets);
            knownShort|=at(v);
        }
        return oddShort[v];
    }
    bool longOdd(int a,int b){
        if(!((knownLong[a]>>b)&1)){
            knownLong[a]|=at(b);
            knownLong[b]|=at(a);
            if(g.exact(a,b,31,internal&~(at(a)|at(b)))){
                oddLong[a]|=at(b);
                oddLong[b]|=at(a);
            }
        }
        return oddLong[a]&at(b);
    }

    template<class Sink> void pivot(int v,int lo,int hi,Bits defer,Sink& save) {
        Bits remaining=g.front&~at(v);
        int spare=width-sizeOf(remaining);
        int deg=sizeOf(g.edge[v]);
        // lo,hi limit fresh leaves, not all new neighbours.
        int need=3-deg;
        if(need<lo||spare<lo) return;
        Bits possible=remaining&~(g.ban[v]|full|(v==g.n?0:defer));
        if(need==lo) possible=0;
        if(v!=g.n && possible) possible&=~shortOdd(v);
        if(sizeOf(possible)+std::min(hi,spare)<need) return;
        Bits pairs[N], checked[N];
        Bits ready=0;
        for(Bits sub=possible;;sub=(sub-1)&possible) {
            int used=sizeOf(sub);
            int lower=need-used,upper=std::min(hi,spare);
            if(lower<lo) upper=-1;
            bool ok=lower>=lo&&lower<=upper;
            for(Bits t=sub;ok&&t;t&=t-1){
                int i=first(t);
                Bits rest=t&(t-1);
                if(!rest) break;
                if(!(ready&at(i))){
                    pairs[i]=shortReach(i,(at(g.n)-1)&~(at(i)|at(v)),14,possible&~(at(i+1)-1));
                    checked[i]=0;
                    ready|=at(i);
                }
                if(pairs[i]&rest) ok=false;
            }
            if(ok&&v<g.n) for(Bits t=sub;t;t&=t-1){
                if(longOdd(v,first(t))){ok=false;break;}
            }
            for(Bits t=sub;ok&&(t&(t-1));t&=t-1){
                int i=first(t);
                for(Bits r=(t&(t-1))&~checked[i];r;r&=r-1){
                    int j=first(r);
                    checked[i]|=at(j);
                    if(g.exact(i,j,30,internal&~(at(v)|at(i)|at(j)))){
                        pairs[i]|=at(j);
                        ok=false;
                        break;
                    }
                }
            }
            if(ok) {
                int fresh=lower;
                State h=g;
                h.n=g.n+(g.n==v)+fresh;
                Bits born=at(h.n)-at(h.n-fresh);
                h.front=remaining|born;
                h.ban[v]=0;
                for(Bits mask=remaining;mask;mask&=mask-1){
                    int u=first(mask);
                    h.ban[u]&=remaining;
                    h.ban[u]|=((defer&at(u))?remaining:defer)&~at(u);
                }
                h.edge[v]|=born|sub;
                for(Bits m=born|sub;m;m&=m-1) h.edge[first(m)]|=at(v);
                save(h);
            }
            if(!sub) break;
        }
    }

    template<class Sink> void advance(Sink save) {
        if(Bits forced=g.front&internal){
            pivot(first(forced),0,1,0,save);
            return;
        }
#ifdef PLAIN
        for(Bits m=g.front;m;m&=m-1) pivot(first(m),0,2,0,save);
        pivot(g.n,0,3,0,save);
#else
        // Every live vertex has one revealed edge. A live vertex with an
        // unexposed live neighbour has at most one previously unseen neighbour.
        Bits skipped=0;
        for(Bits m=g.front;m;m&=m-1){
            int v=first(m);
            pivot(v,0,1,skipped,save);
            skipped|=at(v);
        }
        // If all live vertices are independent, remember this for the future.
        for(Bits m=g.front;m;m&=m-1) {
            int v=first(m);
            pivot(v,2,2,g.front&~at(v),save);
        }
        pivot(g.n,0,3,g.front,save);
#endif
    }
};

#ifndef UNIT
int main(int argc,char** argv){
    int w=argc>1?std::stoi(argv[1]):6;
    if(w<3||w>7) return 1;
    std::vector<std::string> curr(1);
    double start=omp_get_wtime();
    for(int step=0;!curr.empty();++step){
        std::cout<<step<<' '<<curr.size()<<' '<<omp_get_wtime()-start<<std::endl;
        bool guard=step+w+1>=N||curr.size()>1750000;
        if(argc==3){
            std::sort(curr.begin(),curr.end());
            std::ofstream out("wide.tmp",std::ios::binary);
            out<<w<<" "<<step<<" "<<curr.size()<<"\n";
            for(const auto& key:curr) {
                if(key.size()>=65536) return 4;
                out.put(key.size()/256);
                out.put(key.size()%256);
                out.write(key.data(),key.size());
            }
            out.close();
            if(!out || std::system("sha256sum wide.tmp | cut -c1-64 >> digests"))return 4;
            if(step==54 && std::rename("wide.tmp","wide.bin"))return 4;
        }
        if(guard) return 2;
        std::array<std::unordered_set<std::string>,128> next;
        std::mutex locks[128];
        long long sz=curr.size();
        #pragma omp parallel for num_threads(4) schedule(dynamic,128)
        for(long long i=0;i<sz;++i){
            State s(curr[i]);
            if(s.n-sizeOf(s.front)!=step||sizeOf(s.front)>w) std::abort();
            Search(s,w).advance([&](const State& h){
                if(!h.front){std::cerr<<"completion\n";std::exit(3);}
                auto key=h.pack();
                auto bucket=std::hash<std::string>{}(key)%next.size();
                std::lock_guard lock(locks[bucket]);
                next[bucket].emplace(std::move(key));
            });
        }
        curr.clear();
        for(auto& group:next) while(!group.empty()){
            curr.emplace_back(std::move(group.extract(group.begin()).value()));
        }
    }
    std::cout<<"exhausted"<<std::endl;
}
#endif
